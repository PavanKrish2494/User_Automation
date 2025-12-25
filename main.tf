resource "aws_instance" "mumbai_ec2" {
  count         = 2
  ami           = var.ami_id
  instance_type = var.instance_type

  availability_zone = element(
    ["ap-south-1a", "ap-south-1b"],
    count.index
  )

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  user_data = <<EOF
#!/bin/bash
set -xe

dnf update -y
dnf install nginx -y

systemctl daemon-reexec
systemctl enable nginx
systemctl start nginx

AZ_NAME="${element(["ap-south-1a", "ap-south-1b"], count.index)}"

cat <<HTML > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Merry Christmas</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
body {
  margin: 0;
  font-family: "Segoe UI", Arial, sans-serif;
  background: linear-gradient(to bottom, #cfe9ff, #eaf6ff);
  color: #0b3c5d;
  overflow-x: hidden;
  text-align: center;
}

/* STAR BACKGROUND */
.stars {
  position: fixed;
  width: 100%;
  height: 100%;
  background:
    radial-gradient(2px 2px at 20% 30%, white, transparent),
    radial-gradient(2px 2px at 70% 20%, white, transparent),
    radial-gradient(2px 2px at 40% 80%, white, transparent),
    radial-gradient(1.5px 1.5px at 80% 60%, white, transparent),
    radial-gradient(1.5px 1.5px at 10% 70%, white, transparent);
  animation: twinkle 3s infinite alternate;
  z-index: -1;
}

@keyframes twinkle {
  from { opacity: 0.6; }
  to { opacity: 1; }
}

.container {
  padding: 60px 20px;
}

h1 {
  font-size: 3.2em;
  margin-bottom: 5px;
}

h2 {
  font-weight: 300;
  margin-top: 0;
}

/* CARD */
.card {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 16px;
  padding: 35px;
  max-width: 650px;
  margin: 40px auto;
  box-shadow: 0 15px 35px rgba(0,0,0,0.1);
}

p {
  font-size: 1.15em;
  line-height: 1.7;
}

/* ICONS */
.icons {
  font-size: 70px;
  margin-bottom: 20px;
}

.trees {
  font-size: 50px;
  margin-top: 30px;
}

/* SNOW */
.snow {
  position: fixed;
  top: -10px;
  width: 100%;
  height: 100%;
  pointer-events: none;
}

.snow span {
  position: absolute;
  color: white;
  font-size: 14px;
  animation: fall linear infinite;
}

@keyframes fall {
  to {
    transform: translateY(110vh);
  }
}
</style>
</head>

<body>

<div class="stars"></div>

<!-- SNOW EFFECT -->
<div class="snow">
  <span style="left:5%; animation-duration:8s;">❄</span>
  <span style="left:15%; animation-duration:10s;">❄</span>
  <span style="left:30%; animation-duration:9s;">❄</span>
  <span style="left:45%; animation-duration:11s;">❄</span>
  <span style="left:60%; animation-duration:8s;">❄</span>
  <span style="left:75%; animation-duration:10s;">❄</span>
  <span style="left:90%; animation-duration:9s;">❄</span>
</div>

<div class="container">

  <div class="icons">🎅 ⭐ 🎄</div>

  <h1>Merry Christmas</h1>
  <h2>Season’s Greetings</h2>

  <div class="card">
    <p>
      May this Christmas fill your life with <strong>joy, peace, and success</strong>.
      Let the stars shine bright on your dreams and bring warmth to your heart.
    </p>

    <p>
      May Santa bring happiness, prosperity, and new opportunities in the coming year.
    </p>

    <p style="margin-top: 25px; font-size: 1.15rem; color: #1f6fb2;">
      Warm Christmas Greetings,<br>
      <strong>— Krishna Pavan</strong>
    </p>
  </div>

  <div class="trees">🎄 🎄 🎄 🎄 🎄</div>

</div>

</body>
</html>
HTML

EOF

  tags = {
    Name = "mum-ec2-${count.index + 1}"
    AZ   = element(["ap-south-1a", "ap-south-1b"], count.index)
  }
}

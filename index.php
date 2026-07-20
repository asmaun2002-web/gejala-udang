<?php
include 'functions.php';
//if(empty(_session('login')))
//header("location:login.php");
?>
<!DOCTYPE html>
<html lang="en">

<head>
	<meta charset="utf-8" />
	<meta http-equiv="X-UA-Compatible" content="IE=edge" />
	<meta name="viewport" content="width=device-width, initial-scale=1" />
	<link rel="icon" href="assets/favicon.ico" />

	<title>Sistem Pakar Deteksi Penyakit Udang</title>
	<link href="assets/css/yeti-bootstrap.min.css" rel="stylesheet" />
	<link href="assets/css/select2.min.css" rel="stylesheet" />
	<script src="assets/js/jquery.min.js"></script>
	<script src="assets/js/bootstrap.min.js"></script>
	<script src="assets/js/select2.min.js"></script>

	<style>
	/* === NAVBAR STYLING === */
	.navbar {
		background: linear-gradient(to right, #4caf50, #d4ed91);
		border: none;
		box-shadow: 0 3px 15px rgba(0, 0, 0, 0.2);
	}

	.navbar-nav>li {
		position: relative;
		margin: 0 5px;
	}

	.navbar-nav>li>a {
		color: #363636ff !important;
		font-weight: 600;
		letter-spacing: 0.5px;
		padding: 12px 18px;
		border-radius: 10px;
		transition: all 0.3s ease;
		position: relative;
		overflow: hidden;
	}

	/* Efek garis bawah animasi */
	.navbar-nav>li>a::after {
		content: '';
		position: absolute;
		width: 0%;
		height: 3px;
		left: 50%;
		bottom: 6px;
		background: linear-gradient(to right, #c6ff00, #76ff03);
		transition: all 0.3s ease;
		border-radius: 3px;
		transform: translateX(-50%);
	}

	.navbar-nav>li>a:hover::after {
		width: 80%;
	}

	/* Efek glow ketika hover */
	.navbar-nav>li>a:hover {
		color: #fdfd96 !important;
		background: rgba(255, 255, 255, 0.15);
		box-shadow: 0 0 15px rgba(200, 255, 100, 0.6);
		transform: translateY(-2px);
	}

	/* Efek halus saat klik (active) */
	.navbar-nav>li.active>a,
	.navbar-nav>li>a:active {
		background: rgba(255, 255, 255, 0.25);
		box-shadow: inset 0 0 10px rgba(255, 255, 255, 0.4);
		color: #181818ff !important;
	}

	.navbar-brand {
		font-weight: 700;
		color: #343333ff !important;
		font-size: 22px;
		text-shadow: 0 2px 6px rgba(0, 0, 0, 0.3);
		transition: 0.3s;
	}

	.navbar-brand:hover {
		color: #ffff99 !important;
		transform: scale(1.05);
	}
</style>

	<style>
		body {
			background: linear-gradient(to right, #d4ed91, #a8e063);
			font-family: "Segoe UI", sans-serif;
			color: #2e4e1f;
		}

		.container {
			background: #ffffffd0;
			padding: 25px;
			border-radius: 15px;
			box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
			margin-top: 20px;
			margin-bottom: 40px;
		}

		h1, h2, h3 {
			color: #2e7d32;
			font-weight: bold;
		}

		.footer {
			background: linear-gradient(to right, #81c784, #dce775);
			padding: 15px 0;
			color: #2e4e1f;
			text-align: center;
			font-weight: 500;
			box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
			border-top-left-radius: 15px;
			border-top-right-radius: 15px;
		}

		.btn-primary {
			background-color: #4caf50;
			border-color: #4caf50;
		}

		.btn-primary:hover {
			background-color: #66bb6a;
			border-color: #66bb6a;
		}

		select {
			border-radius: 10px;
			border: 2px solid #c5e1a5;
		}

	</style>

	<script type="text/javascript">
		$(function() {
			$("select:not(.default)").select2();
		})
	</script>
</head>

<body>
	<nav class="navbar navbar-default navbar-static-top">
		<div class="container">
			<div class="navbar-header">
				<button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#navbar" aria-expanded="false" aria-controls="navbar">
					<span class="sr-only">Toggle navigation</span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
				</button>
				<a class="navbar-brand" href="?">🦐 Penyakit Udang</a>
			</div>
			<div id="navbar" class="navbar-collapse collapse">
				<ul class="nav navbar-nav">
					<?php if (_session('level') == 'admin') : ?>
						<li><a href="?m=diagnosa"><span class="glyphicon glyphicon-pushpin"></span> Diagnosa</a></li>
						<li><a href="?m=gejala"><span class="glyphicon glyphicon-flash"></span> Gejala</a></li>
						<li><a href="?m=relasi"><span class="glyphicon glyphicon-random"></span> Relasi</a></li>
						<li><a href="?m=rule"><span class="glyphicon glyphicon-book"></span> Rule</a></li>
						<li><a href="aksi.php?m=konsultasi&act=new"><span class="glyphicon glyphicon-stats"></span> Konsultasi</a></li>
						<!-- <li><a href="?m=password"><span class="glyphicon glyphicon-lock"></span>Reset Password</a></li> -->
						<li><a href="?m=user"><span class="glyphicon glyphicon-user"></span> List User</a></li>
						<li><a href="aksi.php?act=logout"><span class="glyphicon glyphicon-log-out"></span> Logout (<?= _session('login') ?>)</a></li>
					<?php elseif (_session('level') == 'user') : ?>
						<!-- <li><a href="?m=diagnosa_user"><span class="glyphicon glyphicon-pushpin"></span> Diagnosa</a></li>
						<li><a href="?m=gejala_user"><span class="glyphicon glyphicon-flash"></span> Gejala</a></li> -->
						<li><a href="aksi.php?m=konsultasi&act=new"><span class="glyphicon glyphicon-stats"></span> Konsultasi</a></li>
						<li><a href="?m=password"><span class="glyphicon glyphicon-lock"></span> Password</a></li>
						<li><a href="aksi.php?act=logout"><span class="glyphicon glyphicon-log-out"></span> Logout (<?= _session('login') ?>)</a></li>
					<?php else : ?>
						<!-- <li><a href="?m=bantuan"><span class="glyphicon glyphicon-question-sign"></span> Bantuan</a></li> -->
						<li><a href="?m=login"><span class="glyphicon glyphicon-log-in"></span> Masuk</a></li>
						<!-- <li><a href="?m=signup"><span class="glyphicon glyphicon-pencil"></span> Daftar</a></li> -->
					<?php endif ?>
				</ul>
			</div>
		</div>
	</nav>

	<div class="container">
		<?php
		if (!_session('login') && in_array($mod, array('diagnosa', 'gejala', 'relasi', 'rule', 'password')))
			$mod = 'home';

		if (file_exists($mod . '.php'))
			include $mod . '.php';
		else
			include 'home.php';
		?>
	</div>

	<footer class="footer">
		<div class="container">
			<p>🐠 Sistem Pakar Deteksi Penyakit Udang &copy; <?= date('Y') ?> <br>
			<p>Created By Asmaun Hasyanah Sary</p>
		</div>
	</footer>
</body>

</html>

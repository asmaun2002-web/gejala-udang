<div style="
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    background: linear-gradient(135deg, #a8e063, #f9f871);
    font-family: 'Poppins', sans-serif;
">
    <div style="
        background: #ffffff;
        padding: 40px 50px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        width: 100%;
        max-width: 450px;
        text-align: center;
    ">
        <div class="page-header" style="border-bottom: none; margin-bottom: 25px;">
            <h2 style="font-weight: 700; color: #2e7d32;">🦐 Daftar Akun Baru</h2>
            <p style="color: #7b7b7b; font-size: 14px;">Bergabung untuk menggunakan Sistem Pakar Deteksi Penyakit Udang</p>
        </div>

        <?php if ($_POST) include 'aksi.php'; ?>

        <form method="post">
            <div class="form-group" hidden>
                <label>Kode <span class="text-danger">*</span></label>
                <input type="text" class="form-control" name="kode"
                    value="<?= set_value('kode_user', kode_oto('kode_user', 'tb_admin', 'U', 3)) ?>" />
            </div>

            <div class="form-group" style="text-align: left;">
                <label style="font-weight: 600; color: #33691e;">Nama Lengkap <span class="text-danger">*</span></label>
                <input class="form-control" type="text" name="nama" placeholder="Masukkan Nama Lengkap" required
                    style="border-radius: 10px; border: 2px solid #c5e1a5; height: 45px;">
            </div>

            <div class="form-group" style="text-align: left; margin-top: 15px;">
                <label style="font-weight: 600; color: #33691e;">Username <span class="text-danger">*</span></label>
                <input type="text" class="form-control" placeholder="Masukkan Username" name="user" required
                    style="border-radius: 10px; border: 2px solid #c5e1a5; height: 45px;">
            </div>

            <div class="form-group" style="text-align: left; margin-top: 15px;">
                <label style="font-weight: 600; color: #33691e;">Password <span class="text-danger">*</span></label>
                <input type="password" class="form-control" placeholder="Masukkan Password" name="pass" required
                    style="border-radius: 10px; border: 2px solid #c5e1a5; height: 45px;">
            </div>

            <div class="form-group" style="text-align: left; margin-top: 15px;">
                <label style="font-weight: 600; color: #33691e;">Level</label>
                <select class="form-control" name="level"
                    style="border-radius: 10px; border: 2px solid #c5e1a5; height: 45px;"
                    readonly>
                    <option value="user" selected>User</option>
                </select>
            </div>

            <div class="form-group" style="margin-top: 25px;">
                <button type="submit" class="btn btn-success btn-block" style="
                    background: linear-gradient(to right, #66bb6a, #dce775);
                    border: none;
                    border-radius: 12px;
                    color: #1b5e20;
                    font-weight: 600;
                    padding: 10px;
                    transition: 0.3s;
                ">
                    <span class="glyphicon glyphicon-user"></span> Daftar
                </button>
            </div>
        </form>

        <p style="margin-top: 20px; font-size: 13px; color: #666;">
            Sudah punya akun? <a href="?m=login" style="color: #43a047; font-weight: 600;">Masuk Sekarang</a>
        </p>
    </div>
</div>
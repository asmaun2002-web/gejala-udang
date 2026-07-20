<div class="page-header text-center">
    <h1 class="entry-title text-3xl font-bold text-teal-700">
        Alur Sistem Pakar Diagnosis Penyakit Udang
    </h1>
</div>

<div class="diagram-container">
    <div class="diagram-box start">Petambak Menginput Gejala</div>
    <div class="diagram-arrow">⬇</div>

    <div class="diagram-box process">Sistem Menganalisis Data Gejala</div>
    <div class="diagram-arrow">⬇</div>

    <div class="diagram-box decision">AI Melakukan Pencocokan dengan Basis Pengetahuan</div>
    <div class="diagram-arrow">⬇</div>

    <div class="diagram-box result">Menampilkan Diagnosis Penyakit Udang</div>
    <div class="diagram-arrow">⬇</div>

    <div class="diagram-box action">Saran Tindakan & Pencegahan</div>
</div>

<style>
.diagram-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 15px;
    margin: 40px auto;
    max-width: 600px;
}

.diagram-box {
    background: linear-gradient(135deg, #aeea00, #00c853);
    color: white;
    font-weight: 600;
    text-align: center;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    width: 100%;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.diagram-box:hover {
    transform: scale(1.05);
    box-shadow: 0 8px 25px rgba(0, 128, 0, 0.4);
}

.diagram-arrow {
    font-size: 2rem;
    color: #009688;
    animation: arrow-bounce 1.2s infinite;
}

@keyframes arrow-bounce {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(5px); }
}

.start {
    background: linear-gradient(135deg, #d4e157, #aed581);
}

.process {
    background: linear-gradient(135deg, #81c784, #43a047);
}

.decision {
    background: linear-gradient(135deg, #66bb6a, #2e7d32);
}

.result {
    background: linear-gradient(135deg, #ffee58, #fbc02d);
}

.action {
    background: linear-gradient(135deg, #cddc39, #9e9d24);
}
</style>

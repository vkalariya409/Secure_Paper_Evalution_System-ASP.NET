/* ==========================================================================
   SecurePaper - Chart.js Landing Preview Initialization
   ========================================================================== */

document.addEventListener('DOMContentLoaded', () => {
  initHeroDashboardChart();
});

function initHeroDashboardChart() {
  const heroCtx = document.getElementById('heroLiveChart');
  if (heroCtx && typeof Chart !== 'undefined') {
    new Chart(heroCtx, {
      type: 'line',
      data: {
        labels: ['09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00'],
        datasets: [{
          label: 'Live Concurrent Exams',
          data: [120, 290, 450, 680, 820, 750, 940],
          borderColor: '#4f46e5',
          borderWidth: 3,
          backgroundColor: (context) => {
            const chart = context.chart;
            const { ctx, chartArea } = chart;
            if (!chartArea) return null;
            const gradient = ctx.createLinearGradient(0, chartArea.top, 0, chartArea.bottom);
            gradient.addColorStop(0, 'rgba(79, 70, 229, 0.35)');
            gradient.addColorStop(1, 'rgba(6, 182, 212, 0.0)');
            return gradient;
          },
          fill: true,
          tension: 0.4,
          pointRadius: 4,
          pointBackgroundColor: '#06b6d4'
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false },
          tooltip: {
            backgroundColor: '#0b0f19',
            titleFont: { family: 'Plus Jakarta Sans', weight: '700' },
            bodyFont: { family: 'Plus Jakarta Sans' },
            padding: 10,
            cornerRadius: 8
          }
        },
        scales: {
          x: { grid: { display: false } },
          y: { grid: { color: 'rgba(226, 232, 240, 0.5)' }, beginAtZero: true }
        }
      }
    });
  }
}

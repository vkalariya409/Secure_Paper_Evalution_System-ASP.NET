/* ==========================================================================
   SecurePaper - Core Frontend JavaScript Framework
   Unified Session, Demo Store, Sidebar Toggle, Web Crypto Encryption & Helpers
   ========================================================================== */

document.addEventListener('DOMContentLoaded', () => {
  initSidebarToggle();
  initAuthSessionUI();
  initDepartmentFilter();
  initQuizBuilder();
  initPaperEvaluator();
});

/* --------------------------------------------------------------------------
   1. Demo LocalStorage Data Store (Frontend Simulation Only)
   -------------------------------------------------------------------------- */
const SP_STORE_KEY = 'securepaper_demo_db_v1';
const SP_SESSION_KEY = 'securepaper_demo_session_v1';

const DEFAULT_DB = {
  departments: [
    { id: 'DEPT-01', name: 'Bachelor of Computer Applications', code: 'BCA', head: 'Dr. Sarah Jenkins' },
    { id: 'DEPT-02', name: 'Master of Computer Applications', code: 'MCA', head: 'Dr. Alan Grant' },
    { id: 'DEPT-03', name: 'Bachelor of Business Administration', code: 'BBA', head: 'Prof. Elena Vance' },
    { id: 'DEPT-04', name: 'B.Tech Computer Science', code: 'B.Tech', head: 'Dr. Vikram Mehta' }
  ],
  subjects: [
    { id: 'SUB-01', code: 'BCA-201', name: 'ASP.NET Web Development', department: 'BCA', semester: 'Sem 4', faculty: 'Dr. Sarah Jenkins' },
    { id: 'SUB-02', code: 'BCA-202', name: 'C# Programming Language', department: 'BCA', semester: 'Sem 4', faculty: 'Dr. Sarah Jenkins' },
    { id: 'SUB-03', code: 'BCA-203', name: 'SQL Server Database System', department: 'BCA', semester: 'Sem 4', faculty: 'Prof. Michael Chen' },
    { id: 'SUB-04', code: 'MCA-101', name: 'Enterprise Architecture', department: 'MCA', semester: 'Sem 1', faculty: 'Dr. Alan Grant' },
    { id: 'SUB-05', code: 'MCA-202', name: 'Cyber Security & Cryptography', department: 'MCA', semester: 'Sem 2', faculty: 'Dr. Sarah Jenkins' }
  ],
  students: [
    { id: 'STU-01', enrollment: 'ENR-2024-001', name: 'Alex Rivera', email: 'alex.rivera@student.edu', department: 'BCA', semester: 'Sem 4', status: 'Active' },
    { id: 'STU-02', enrollment: 'ENR-2024-002', name: 'Priya Sharma', email: 'priya.sharma@student.edu', department: 'BCA', semester: 'Sem 4', status: 'Active' },
    { id: 'STU-03', enrollment: 'ENR-2024-003', name: 'Daniel Brooks', email: 'daniel.brooks@student.edu', department: 'MCA', semester: 'Sem 1', status: 'Active' },
    { id: 'STU-04', enrollment: 'ENR-2024-004', name: 'Neha Patel', email: 'neha.patel@student.edu', department: 'BBA', semester: 'Sem 2', status: 'Active' }
  ],
  faculty: [
    { id: 'FAC-01', empId: 'EMP-8842', name: 'Dr. Sarah Jenkins', email: 'sarah.jenkins@university.edu', department: 'BCA', designation: 'Associate Professor', status: 'Active' },
    { id: 'FAC-02', empId: 'EMP-8845', name: 'Prof. Michael Chen', email: 'michael.chen@university.edu', department: 'BCA', designation: 'Assistant Professor', status: 'Active' },
    { id: 'FAC-03', empId: 'EMP-8901', name: 'Dr. Alan Grant', email: 'alan.grant@university.edu', department: 'MCA', designation: 'Professor & HOD', status: 'Active' }
  ],
  evaluators: [
    { id: 'EVL-01', evalId: 'EVL-401', name: 'Prof. Robert Langdon', email: 'robert.langdon@university.edu', department: 'BCA', specialization: 'Web & .NET Systems', status: 'Active' },
    { id: 'EVL-02', evalId: 'EVL-402', name: 'Dr. Clara Oswald', email: 'clara.oswald@university.edu', department: 'MCA', specialization: 'Cyber Security', status: 'Active' }
  ],
  exams: [
    { id: 'EXM-101', name: 'ASP.NET Mid-Term Quiz', subject: 'BCA-201 - ASP.NET Web Development', type: 'Quiz', startDate: '2026-12-05', startTime: '09:00', endDate: '2026-12-10', duration: 15, status: 'Active' },
    { id: 'EXM-102', name: 'ASP.NET End-Sem Theory', subject: 'BCA-201 - ASP.NET Web Development', type: 'Theory', startDate: '2026-12-05', startTime: '10:00', endDate: '2026-12-12', duration: 60, status: 'Active' },
    { id: 'EXM-103', name: 'SQL Server Practical Lab', subject: 'BCA-203 - SQL Server Database System', type: 'Practical', startDate: '2026-12-05', startTime: '11:00', endDate: '2026-12-15', duration: 45, status: 'Active' },
    { id: 'EXM-104', name: 'C# Programming Final', subject: 'BCA-202 - C# Programming Language', type: 'Theory', startDate: '2026-12-20', startTime: '10:00', endDate: '2026-12-20', duration: 90, status: 'Inactive' }
  ],
  papers: [
    { id: 'PAP-01', name: 'ASP.NET Mid-Term Quiz Paper', faculty: 'Dr. Sarah Jenkins', subject: 'BCA-201', type: 'Quiz', uploadDate: '2026-12-01', encryptedFile: 'ASPNET_MidTerm_Quiz.spenc', encryptionStatus: 'Encrypted (AES-GCM)', approvalStatus: 'Approved' },
    { id: 'PAP-02', name: 'ASP.NET End-Sem Theory Set-A', faculty: 'Dr. Sarah Jenkins', subject: 'BCA-201', type: 'Theory', uploadDate: '2026-12-03', encryptedFile: 'BCA201_Theory_SetA.spenc', encryptionStatus: 'Encrypted (AES-GCM)', approvalStatus: 'Pending' },
    { id: 'PAP-03', name: 'SQL Server Practical Problem Set', faculty: 'Prof. Michael Chen', subject: 'BCA-203', type: 'Practical', uploadDate: '2026-12-04', encryptedFile: 'BCA203_Practical_Lab.spenc', encryptionStatus: 'Encrypted (AES-GCM)', approvalStatus: 'Pending' }
  ],
  monitoring: [
    { id: 'MON-01', examName: 'ASP.NET Mid-Term Quiz', totalStudents: 64, activeStudents: 18, completedStudents: 42, violations: 3, status: 'Active' },
    { id: 'MON-02', examName: 'ASP.NET End-Sem Theory', totalStudents: 64, activeStudents: 12, completedStudents: 10, violations: 1, status: 'Active' },
    { id: 'MON-03', examName: 'SQL Server Practical Lab', totalStudents: 58, activeStudents: 9, completedStudents: 25, violations: 0, status: 'Active' }
  ],
  answerSheets: [
    { id: 'SCR-9901', studentName: 'Alex Rivera', enrollment: 'ENR-2024-001', department: 'BCA', subject: 'BCA-201 - ASP.NET Web Development', examName: 'ASP.NET End-Sem Theory', examType: 'Theory', pdfName: 'Alex_Rivera_BCA201_AnswerSheet.pdf', marks: 46, totalMarks: 50, feedback: 'Exceptional understanding of ASP.NET Web Forms state management and database connectivity.', status: 'Pending' },
    { id: 'SCR-9902', studentName: 'Priya Sharma', enrollment: 'ENR-2024-002', department: 'BCA', subject: 'BCA-202 - C# Programming Language', examName: 'C# Programming Unit Test', examType: 'Theory', pdfName: 'Priya_Sharma_BCA202_AnswerSheet.pdf', marks: 42, totalMarks: 50, feedback: 'Good OOP concepts and clean exception handling examples.', status: 'Completed' },
    { id: 'SCR-9903', studentName: 'Daniel Brooks', enrollment: 'ENR-2024-003', department: 'MCA', subject: 'MCA-101 - Enterprise Architecture', examName: 'Enterprise Architecture Practical', examType: 'Practical', pdfName: 'Daniel_Brooks_MCA101_Practical.pdf', marks: 0, totalMarks: 50, feedback: '', status: 'Pending' }
  ],
  studentHistory: [
    { id: 'HIS-01', examName: 'C# Programming Unit Test', subject: 'BCA-202 - C# Programming Language', date: '2026-11-22', type: 'Quiz', status: 'Submitted' },
    { id: 'HIS-02', examName: 'SQL Server Mid-Sem', subject: 'BCA-203 - SQL Server Database System', date: '2026-11-28', type: 'Theory', status: 'Evaluated' }
  ],
  results: [
    { id: 'RES-01', examName: 'C# Programming Unit Test', subject: 'BCA-202 - C# Programming Language', totalMarks: 50, obtainedMarks: 44, status: 'Passed' },
    { id: 'RES-02', examName: 'SQL Server Mid-Sem', subject: 'BCA-203 - SQL Server Database System', totalMarks: 50, obtainedMarks: 41, status: 'Passed' }
  ]
};

window.SPStore = {
  getDB() {
    try {
      const raw = localStorage.getItem(SP_STORE_KEY);
      if (!raw) {
        localStorage.setItem(SP_STORE_KEY, JSON.stringify(DEFAULT_DB));
        return JSON.parse(JSON.stringify(DEFAULT_DB));
      }
      return JSON.parse(raw);
    } catch {
      return JSON.parse(JSON.stringify(DEFAULT_DB));
    }
  },
  saveDB(db) {
    localStorage.setItem(SP_STORE_KEY, JSON.stringify(db));
  },
  getSession() {
    try {
      const raw = localStorage.getItem(SP_SESSION_KEY);
      return raw ? JSON.parse(raw) : null;
    } catch {
      return null;
    }
  },
  setSession(session) {
    localStorage.setItem(SP_SESSION_KEY, JSON.stringify(session));
  },
  clearSession() {
    localStorage.removeItem(SP_SESSION_KEY);
  }
};

/* --------------------------------------------------------------------------
   2. Common Auth Session UI & Logout Handler
   -------------------------------------------------------------------------- */
function initAuthSessionUI() {
  const session = window.SPStore.getSession();
  if (session) {
    const nameEls = document.querySelectorAll('.sp-user-name');
    const roleEls = document.querySelectorAll('.sp-user-role');
    nameEls.forEach(el => {
      if (session.name) el.textContent = session.name;
    });
    roleEls.forEach(el => {
      if (session.roleLabel) el.textContent = session.roleLabel;
    });
  }

  document.querySelectorAll('.sp-logout-btn').forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      window.SPStore.clearSession();
      const inSubfolder = /\/(admin|faculty|student|evaluator)\//i.test(window.location.pathname);
      window.location.href = inSubfolder ? '../login.html' : 'login.html';
    });
  });
}

/* --------------------------------------------------------------------------
   3. Responsive White Sidebar Toggle + Mobile Overlay
   -------------------------------------------------------------------------- */
function initSidebarToggle() {
  const sidebarToggler = document.querySelector('.sp-sidebar-toggler');
  const sidebar = document.querySelector('.sp-sidebar');

  if (sidebarToggler && sidebar) {
    let overlay = document.querySelector('.sp-sidebar-overlay');
    if (!overlay) {
      overlay = document.createElement('div');
      overlay.className = 'sp-sidebar-overlay';
      document.body.appendChild(overlay);
    }

    const closeSidebar = () => {
      sidebar.classList.remove('show');
      overlay.classList.remove('show');
    };

    sidebarToggler.addEventListener('click', () => {
      sidebar.classList.toggle('show');
      overlay.classList.toggle('show');
    });

    overlay.addEventListener('click', closeSidebar);
  }
}

/* --------------------------------------------------------------------------
   4. Web Crypto API AES-GCM Paper Encryption Demo (Frontend Only)
   Generates a fresh ephemeral 256-bit AES-GCM key & random 12-byte IV per file.
   Note: For demonstration only; real security requires backend key management.
   -------------------------------------------------------------------------- */
window.encryptPaperFileDemo = async function(file) {
  if (!file) throw new Error('No file selected.');
  if (!window.crypto || !window.crypto.subtle) {
    throw new Error('Web Crypto API is not available in this browser context.');
  }

  const buffer = await file.arrayBuffer();
  const iv = window.crypto.getRandomValues(new Uint8Array(12));
  const ephemeralKey = await window.crypto.subtle.generateKey(
    { name: 'AES-GCM', length: 256 },
    false,
    ['encrypt']
  );

  const encryptedBuffer = await window.crypto.subtle.encrypt(
    { name: 'AES-GCM', iv },
    ephemeralKey,
    buffer
  );

  // Build .spenc demo package: magic header + IV + ciphertext
  const headerBytes = new TextEncoder().encode('SPENC_DEMO_AES256GCM_V1:');
  const combined = new Uint8Array(headerBytes.length + iv.length + encryptedBuffer.byteLength);
  combined.set(headerBytes, 0);
  combined.set(iv, headerBytes.length);
  combined.set(new Uint8Array(encryptedBuffer), headerBytes.length + iv.length);

  const baseName = file.name.replace(/\.[^/.]+$/, '');
  const encryptedFileName = `${baseName}.spenc`;
  const blob = new Blob([combined], { type: 'application/octet-stream' });
  const ivHex = Array.from(iv).map(b => b.toString(16).padStart(2, '0')).join('');

  return {
    originalName: file.name,
    encryptedFileName,
    sizeKB: Math.max(1, Math.round(file.size / 1024)),
    encryptedSizeKB: Math.max(1, Math.round(combined.byteLength / 1024)),
    ivHex,
    blob
  };
};

/* --------------------------------------------------------------------------
   5. Toast Feedback Helper
   -------------------------------------------------------------------------- */
window.spShowToast = function(message, variant = 'primary') {
  let container = document.getElementById('spToastContainer');
  if (!container) {
    container = document.createElement('div');
    container.id = 'spToastContainer';
    container.className = 'toast-container position-fixed bottom-0 end-0 p-3';
    container.style.zIndex = '1080';
    document.body.appendChild(container);
  }

  const toastEl = document.createElement('div');
  const bgMap = {
    primary: 'text-bg-primary',
    success: 'text-bg-success',
    danger: 'text-bg-danger',
    warning: 'text-bg-warning'
  };
  toastEl.className = `toast align-items-center ${bgMap[variant] || 'text-bg-primary'} border-0`;
  toastEl.setAttribute('role', 'alert');
  toastEl.innerHTML = `
    <div class="d-flex">
      <div class="toast-body fw-semibold">${message}</div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
    </div>
  `;
  container.appendChild(toastEl);

  if (typeof bootstrap !== 'undefined' && bootstrap.Toast) {
    const toast = new bootstrap.Toast(toastEl, { delay: 3200 });
    toast.show();
    toastEl.addEventListener('hidden.bs.toast', () => toastEl.remove());
  } else {
    setTimeout(() => toastEl.remove(), 3200);
  }
};

/* --------------------------------------------------------------------------
   6. Department to Subject Dynamic Filter System
   -------------------------------------------------------------------------- */
const departmentSubjectsMap = {
  BCA: [
    { name: 'HTML5 & Responsive Web', code: 'BCA-101', credits: 4 },
    { name: 'CSS3 & UI Design', code: 'BCA-102', credits: 4 },
    { name: 'JavaScript & DOM Logic', code: 'BCA-103', credits: 4 },
    { name: 'ASP.NET Web Development', code: 'BCA-201', credits: 4 },
    { name: 'C# Programming Language', code: 'BCA-202', credits: 4 },
    { name: 'SQL Server Database System', code: 'BCA-203', credits: 4 }
  ],
  BBA: [
    { name: 'Principles of Marketing', code: 'BBA-101', credits: 3 },
    { name: 'Financial Accounting', code: 'BBA-102', credits: 4 },
    { name: 'Human Resource Management', code: 'BBA-201', credits: 3 }
  ],
  MCA: [
    { name: 'Enterprise Architecture', code: 'MCA-101', credits: 4 },
    { name: 'Cloud Database Optimization', code: 'MCA-102', credits: 4 },
    { name: 'Cyber Security & Cryptography', code: 'MCA-202', credits: 4 }
  ],
  'B.Tech': [
    { name: 'Digital Logic Design', code: 'CS-101', credits: 4 },
    { name: 'Operating Systems', code: 'CS-201', credits: 4 },
    { name: 'Computer Networks', code: 'CS-202', credits: 4 }
  ]
};

function initDepartmentFilter() {
  const deptDropdown = document.getElementById('spDepartmentSelect');
  const subjectDropdown = document.getElementById('spSubjectSelect');
  const subjectsContainer = document.getElementById('spSubjectsContainer');

  if (deptDropdown) {
    deptDropdown.addEventListener('change', (e) => {
      updateSubjects(e.target.value, subjectDropdown, subjectsContainer);
    });
    if (deptDropdown.value) {
      updateSubjects(deptDropdown.value, subjectDropdown, subjectsContainer);
    }
  }
}

function updateSubjects(dept, subjectDropdown, container) {
  const subjects = departmentSubjectsMap[dept] || departmentSubjectsMap['BCA'];

  if (subjectDropdown) {
    subjectDropdown.innerHTML = '<option value="">-- Select Subject --</option>';
    subjects.forEach(subj => {
      const opt = document.createElement('option');
      opt.value = subj.code;
      opt.textContent = `${subj.code} - ${subj.name}`;
      subjectDropdown.appendChild(opt);
    });
  }

  if (container) {
    container.innerHTML = '';
    subjects.forEach(subj => {
      const cardHTML = `
        <div class="col-md-6 col-lg-4 mb-4">
          <div class="card h-100 sp-card">
            <div class="card-body">
              <div class="d-flex align-items-center justify-content-between mb-3">
                <span class="badge badge-sp primary">${subj.code}</span>
                <span class="text-muted small"><i class="bi bi-clock me-1"></i> ${subj.credits} Credits</span>
              </div>
              <h5 class="card-title fw-bold">${subj.name}</h5>
              <p class="card-text text-muted small">Department: ${dept} | Semester: Active Course</p>
              <div class="d-flex flex-wrap gap-2 mt-3">
                <a href="upload-quiz.html?subject=${encodeURIComponent(subj.code)}" class="btn btn-sm btn-sp-primary"><i class="bi bi-patch-question me-1"></i> Quiz</a>
                <a href="upload-theory.html?subject=${encodeURIComponent(subj.code)}" class="btn btn-sm btn-sp-secondary"><i class="bi bi-file-earmark-pdf me-1"></i> Theory</a>
                <a href="upload-practical.html?subject=${encodeURIComponent(subj.code)}" class="btn btn-sm btn-sp-outline"><i class="bi bi-code-slash me-1"></i> Practical</a>
              </div>
            </div>
          </div>
        </div>
      `;
      container.insertAdjacentHTML('beforeend', cardHTML);
    });
  }
}

/* --------------------------------------------------------------------------
   7. Interactive Quiz Builder (Faculty Portal)
   -------------------------------------------------------------------------- */
function initQuizBuilder() {
  const addQuestionBtn = document.getElementById('spAddQuestionBtn');
  const questionsList = document.getElementById('spQuestionsList');

  if (addQuestionBtn && questionsList) {
    let questionCounter = questionsList.children.length;

    addQuestionBtn.addEventListener('click', () => {
      questionCounter++;
      const qHTML = `
        <div class="card mb-4 sp-card question-item" id="qItem_${questionCounter}">
          <div class="card-header bg-light d-flex justify-content-between align-items-center">
            <span class="fw-bold text-primary"><i class="bi bi-question-circle-fill me-2"></i> Question #${questionCounter}</span>
            <button type="button" class="sp-action-btn delete" title="Remove Question" onclick="removeQuestion('qItem_${questionCounter}')">
              <i class="bi bi-trash"></i>
            </button>
          </div>
          <div class="card-body">
            <div class="mb-3">
              <label class="form-label fw-semibold">Question Statement</label>
              <textarea class="form-control quiz-q-text" rows="2" placeholder="Enter full question description..." required></textarea>
            </div>
            <div class="row g-3 mb-3">
              <div class="col-md-6">
                <label class="form-label text-muted small">Option A</label>
                <div class="input-group">
                  <span class="input-group-text">A</span>
                  <input type="text" class="form-control quiz-opt-a" placeholder="Option A text" required>
                </div>
              </div>
              <div class="col-md-6">
                <label class="form-label text-muted small">Option B</label>
                <div class="input-group">
                  <span class="input-group-text">B</span>
                  <input type="text" class="form-control quiz-opt-b" placeholder="Option B text" required>
                </div>
              </div>
              <div class="col-md-6">
                <label class="form-label text-muted small">Option C</label>
                <div class="input-group">
                  <span class="input-group-text">C</span>
                  <input type="text" class="form-control quiz-opt-c" placeholder="Option C text" required>
                </div>
              </div>
              <div class="col-md-6">
                <label class="form-label text-muted small">Option D</label>
                <div class="input-group">
                  <span class="input-group-text">D</span>
                  <input type="text" class="form-control quiz-opt-d" placeholder="Option D text" required>
                </div>
              </div>
            </div>
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label fw-semibold">Correct Answer</label>
                <select class="form-select quiz-correct">
                  <option value="A">Option A</option>
                  <option value="B">Option B</option>
                  <option value="C">Option C</option>
                  <option value="D">Option D</option>
                </select>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-semibold">Marks</label>
                <input type="number" class="form-control quiz-marks" value="2" min="1" max="20" required>
              </div>
            </div>
          </div>
        </div>
      `;
      questionsList.insertAdjacentHTML('beforeend', qHTML);
    });
  }
}

window.removeQuestion = function(id) {
  const elem = document.getElementById(id);
  if (elem) elem.remove();
};

/* --------------------------------------------------------------------------
   8. Paper Evaluator Calculator Engine
   -------------------------------------------------------------------------- */
function initPaperEvaluator() {
  const markInputs = document.querySelectorAll('.sp-eval-mark-input');
  const totalScoreElem = document.getElementById('spEvalTotalScore');
  const percentageElem = document.getElementById('spEvalPercentage');
  const gradeElem = document.getElementById('spEvalGrade');

  if (markInputs.length && totalScoreElem) {
    const calculateMarks = () => {
      let sum = 0;
      let maxTotal = 0;
      markInputs.forEach(input => {
        const max = parseFloat(input.getAttribute('max')) || 10;
        let val = parseFloat(input.value) || 0;
        if (val > max) { val = max; input.value = max; }
        if (val < 0) { val = 0; input.value = 0; }
        sum += val;
        maxTotal += max;
      });
      totalScoreElem.textContent = sum.toFixed(1);
      const percentage = maxTotal > 0 ? (sum / maxTotal) * 100 : 0;
      if (percentageElem) percentageElem.textContent = `${percentage.toFixed(1)}%`;

      if (gradeElem) {
        if (percentage >= 85) gradeElem.textContent = 'A+ (Excellent)';
        else if (percentage >= 75) gradeElem.textContent = 'A (Very Good)';
        else if (percentage >= 60) gradeElem.textContent = 'B (Good)';
        else if (percentage >= 40) gradeElem.textContent = 'C (Pass)';
        else gradeElem.textContent = 'F (Fail)';
      }
    };

    markInputs.forEach(input => input.addEventListener('input', calculateMarks));
    calculateMarks();
  }
}


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Management System</title>

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: Arial, sans-serif;
    background: #f3f5fa;
    color: #202b45;
}

header {
    background: #182747;
    color: white;
    padding: 22px;
    text-align: center;
}

header p {
    color: #cbd5e1;
    margin-top: 6px;
}

.container {
    max-width: 1100px;
    margin: 25px auto;
    padding: 15px;
}

.stats {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: 15px;
    margin-bottom: 25px;
}

.stat-card {
    background: white;
    padding: 22px;
    border-radius: 12px;
    box-shadow: 0 2px 8px #00000010;
}

.stat-card h3 {
    color: #64748b;
    font-size: 14px;
}

.stat-card p {
    font-size: 27px;
    font-weight: bold;
    margin-top: 10px;
    color: #4f46e5;
}

.panel {
    background: white;
    padding: 22px;
    border-radius: 12px;
    margin-bottom: 22px;
    box-shadow: 0 2px 8px #00000010;
}

h2 {
    margin-bottom: 18px;
    color: #182747;
}

form {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 15px;
}

input, select {
    width: 100%;
    padding: 12px;
    border: 1px solid #d1d5db;
    border-radius: 7px;
    margin-top: 6px;
}

button {
    padding: 11px 16px;
    border: none;
    border-radius: 7px;
    cursor: pointer;
    color: white;
    background: #4f46e5;
    font-weight: bold;
}

button:hover {
    opacity: 0.85;
}

.delete {
    background: #dc2626;
}

.edit {
    background: #0d9488;
    margin-right: 5px;
}

.search {
    margin-bottom: 15px;
}

.table-wrap {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 650px;
}

th, td {
    padding: 13px;
    text-align: left;
    border-bottom: 1px solid #e5e7eb;
}

th {
    background: #eef2ff;
    color: #3730a3;
}

footer {
    text-align: center;
    padding: 20px;
    color: #64748b;
}

</style>
</head>

<body>

<header>
    <h1>Student Management System</h1>
    <p>Manage student information easily</p>
</header>

<div class="container">

    <div class="stats">

        <div class="stat-card">
            <h3>Total Students</h3>
            <p id="total">0</p>
        </div>

        <div class="stat-card">
            <h3>Male Students</h3>
            <p id="male">0</p>
        </div>

        <div class="stat-card">
            <h3>Female Students</h3>
            <p id="female">0</p>
        </div>

    </div>

    <div class="panel">
        <h2 id="formTitle">Register New Student</h2>

        <form id="studentForm">

            <div>
                <label>Full Name</label>
                <input type="text" id="name" required>
            </div>

            <div>
                <label>Admission Number</label>
                <input type="text" id="admission" required>
            </div>

            <div>
                <label>Gender</label>
                <select id="gender" required>
                    <option value="">Select Gender</option>
                    <option>Male</option>
                    <option>Female</option>
                </select>
            </div>

            <div>
                <label>Course</label>
                <input type="text" id="course" required>
            </div>

            <div>
                <label>Email Address</label>
                <input type="email" id="email" required>
            </div>

            <div>
                <label>Year of Study</label>
                <select id="year" required>
                    <option value="">Select Year</option>
                    <option>Year 1</option>
                    <option>Year 2</option>
                    <option>Year 3</option>
                    <option>Year 4</option>
                </select>
            </div>

            <button type="submit" id="submitBtn">
                Add Student
            </button>

            <button type="button" id="cancelBtn"
                style="display:none;background:#64748b"
                onclick="cancelEdit()">
                Cancel Edit
            </button>

        </form>
    </div>

    <div class="panel">
        <h2>Registered Students</h2>

        <input
            class="search"
            type="search"
            id="search"
            placeholder="Search by name or admission number..."
        >

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Admission No.</th>
                        <th>Gender</th>
                        <th>Course</th>
                        <th>Email</th>
                        <th>Year</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody id="studentList"></tbody>
            </table>
        </div>

        <p id="emptyMessage" style="margin-top:15px;color:#64748b">
            No students registered yet.
        </p>
    </div>

</div>

<footer>
    <p>Student Management System | 2026</p>
    <p>Developed as a Computer Science Project</p>
</footer>

<script>

let students = JSON.parse(
    localStorage.getItem("students") || "[]"
);

let editIndex = null;

const form = document.getElementById("studentForm");

function saveData() {
    localStorage.setItem("students", JSON.stringify(students));
}

function updateDashboard() {
    document.getElementById("total").textContent = students.length;

    document.getElementById("male").textContent =
        students.filter(s => s.gender === "Male").length;

    document.getElementById("female").textContent =
        students.filter(s => s.gender === "Female").length;
}

function displayStudents() {
    const list = document.getElementById("studentList");
    const search = document.getElementById("search").value.toLowerCase();

    list.innerHTML = "";

    const filtered = students
        .map((student, index) => ({student, index}))
        .filter(item =>
            item.student.name.toLowerCase().includes(search) ||
            item.student.admission.toLowerCase().includes(search)
        );

    document.getElementById("emptyMessage").style.display =
        filtered.length === 0 ? "block" : "none";

    filtered.forEach(({student, index}) => {
        const row = document.createElement("tr");

        [
            student.name,
            student.admission,
            student.gender,
            student.course,
            student.email,
            student.year
        ].forEach(value => {
            const cell = document.createElement("td");
            cell.textContent = value;
            row.appendChild(cell);
        });

        const actions = document.createElement("td");

        const editButton = document.createElement("button");
        editButton.textContent = "Edit";
        editButton.className = "edit";
        editButton.onclick = () => editStudent(index);

        const deleteButton = document.createElement("button");
        deleteButton.textContent = "Delete";
        deleteButton.className = "delete";
        deleteButton.onclick = () => deleteStudent(index);

        actions.append(editButton, deleteButton);
        row.appendChild(actions);
        list.appendChild(row);
    });

    updateDashboard();
}

form.addEventListener("submit", function(event) {
    event.preventDefault();

    const student = {
        name: document.getElementById("name").value.trim(),
        admission: document.getElementById("admission").value.trim(),
        gender: document.getElementById("gender").value,
        course: document.getElementById("course").value.trim(),
        email: document.getElementById("email").value.trim(),
        year: document.getElementById("year").value
    };

    const duplicate = students.some((s, i) =>
        s.admission.toLowerCase() === student.admission.toLowerCase()
        && i !== editIndex
    );

    if (duplicate) {
        alert("This admission number already exists!");
        return;
    }

    if (editIndex === null) {
        students.push(student);
        alert("Student registered successfully!");
    } else {
        students[editIndex] = student;
        alert("Student updated successfully!");
    }

    saveData();
    form.reset();
    cancelEdit();
    displayStudents();
});

function editStudent(index) {
    const s = students[index];

    document.getElementById("name").value = s.name;
    document.getElementById("admission").value = s.admission;
    document.getElementById("gender").value = s.gender;
    document.getElementById("course").value = s.course;
    document.getElementById("email").value = s.email;
    document.getElementById("year").value = s.year;

    editIndex = index;

    document.getElementById("formTitle").textContent = "Edit Student";
    document.getElementById("submitBtn").textContent = "Update Student";
    document.getElementById("cancelBtn").style.display = "inline-block";

    window.scrollTo(0, 0);
}

function cancelEdit() {
    editIndex = null;
    form.reset();

    document.getElementById("formTitle").textContent = "Register New Student";
    document.getElementById("submitBtn").textContent = "Add Student";
    document.getElementById("cancelBtn").style.display = "none";
}

function deleteStudent(index) {
    if (confirm("Are you sure you want to delete this student?")) {
        students.splice(index, 1);
        saveData();
        displayStudents();
    }
}

document.getElementById("search").addEventListener(
    "input", displayStudents
);

displayStudents();

</script>

</body>
</html>
# ekanini764.github.io
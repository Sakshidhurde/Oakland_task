<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hospital Management System</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<!-- CKEditor -->
<script src="https://cdn.ckeditor.com/4.22.1/full/ckeditor.js"></script>

<style>

body{
    background:#f4f7fb;
    font-family:Arial,Helvetica,sans-serif;
}

/* Header */

.header{
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    color:white;
    padding:20px;
    text-align:center;
}

.header h2{
    margin:0;
    font-weight:bold;
}

/* Card */

.card{
    border-radius:10px;
    box-shadow:0 2px 8px rgba(0,0,0,.1);
}

/* Tabs */

.nav-tabs .nav-link{
    color:#0d6efd;
    font-weight:600;
}

.nav-tabs .nav-link.active{
    background:#0d6efd;
    color:white;
}

/* Modal */

.modal-xl{
    max-width:1000px;
}

.modal-header{
    background:#eef4fb;
}

.modal-title{
    font-weight:bold;
}

/* Table */

.table th{
    width:220px;
}

.table th,
.table td{
    vertical-align:middle;
}

/* CKEditor */

.ck-editor-area{
    margin-top:15px;
}

</style>

</head>

<body>

<div class="header">

<h2>
🏥 Hospital Management System
</h2>


</div>


<div class="container mt-4">

<ul class="nav nav-tabs" id="myTab">

<li class="nav-item">
<button class="nav-link active"
data-bs-toggle="tab"
data-bs-target="#tab1">
Dropdown
</button>
</li>

<li class="nav-item">
<button class="nav-link"
data-bs-toggle="tab"
data-bs-target="#tab2">
Popup
</button>
</li>

<li class="nav-item">
<button class="nav-link"
data-bs-toggle="tab"
data-bs-target="#tab3">
List
</button>
</li>

<li class="nav-item">
<button class="nav-link"
data-bs-toggle="tab"
data-bs-target="#tab4">
Entry
</button>
</li>

<li class="nav-item">
<button class="nav-link"
data-bs-toggle="tab"
data-bs-target="#tab5">
Excel
</button>
</li>

<li class="nav-item">
<button class="nav-link"
data-bs-toggle="tab"
data-bs-target="#tab6">
Web Service
</button>
</li>

<li class="nav-item">
<button class="nav-link"
data-bs-toggle="tab"
data-bs-target="#tab7">
PDF
</button>
</li>

</ul>

<div class="tab-content mt-4">

<!-- ===================== -->
<!-- TAB 1 -->
<!-- ===================== -->

<div class="tab-pane fade show active" id="tab1">

<div class="card p-4">

<div class="row">

<div class="col-md-6">

<label class="fw-bold mb-2">
Department
</label>

<select class="form-select">

<option>Select Department</option>

<option>Cardiology</option>

<option>Neurology</option>

<option>Orthopedics</option>

<option>Radiology</option>

<option>Pathology</option>

<option>ENT</option>

</select>

</div>

<div class="col-md-6">

<label class="fw-bold mb-2">
Static Value 
</label>

<div class="input-group">

<input
type="text"
class="form-control"
placeholder="Select Value">

<select class="form-select"
style="max-width:140px;">

<option>Value 1</option>

<option>Value 2</option>

<option>Value 3</option>

<option>Value 4</option>

</select>

</div>

</div>

</div>

</div>

</div>

<!-- ===================== -->
<!-- TAB 2 -->
<!-- ===================== -->

<div class="tab-pane fade" id="tab2">

<div class="card p-4">



<p class="text-muted">
Click the button below to open the patient details popup.
</p>

<button
class="btn btn-primary"
data-bs-toggle="modal"
data-bs-target="#patientModal">

<i class="bi bi-person-lines-fill"></i>

Patient Details

</button>

</div>

</div>


<!-- Modal -->

<div
class="modal fade"
id="patientModal"
tabindex="-1">

<div class="modal-dialog modal-xl modal-dialog-centered">

<div class="modal-content">

<div class="modal-header">

<h5 class="modal-title">

Patient Details

</h5>

<button
type="button"
class="btn-close"
data-bs-dismiss="modal">

</button>

</div>

<div class="modal-body">

<table class="table table-bordered">

<tr>

<th>Patient Name</th>

<td>John Smith</td>

</tr>

<tr>

<th>MRN</th>

<td>MRN-10025</td>

</tr>

<tr>

<th>Date Of Birth</th>

<td>15-Jan-1998</td>

</tr>

<tr>

<th>Age</th>

<td>27 Years</td>

</tr>

<tr>

<th>Gender</th>

<td>Female</td>

</tr>

<tr>

<th>Department</th>

<td>Cardiology</td>

</tr>

<tr>

<th>Doctor</th>

<td>Dr. Amit Sharma</td>

</tr>

<tr>

<th>Status</th>

<td>Admitted</td>

</tr>

</table>

<div class="ck-editor-area">

<label class="fw-bold mb-2">

Clinical Notes

</label>

<textarea id="editor">

<h2>Patient Report</h2>

<p>
Patient admitted for observation.
</p>

<ul>

<li>Blood Pressure : Normal</li>

<li>Pulse : 78 BPM</li>

<li>Temperature : Normal</li>

<li>Oxygen : 98%</li>

</ul>

<p>

Doctor Recommendation :

Continue medication and observe for 24 hours.

</p>

</textarea>

</div>

</div>

<div class="modal-footer">

<button
class="btn btn-secondary"
data-bs-dismiss="modal">

Close

</button>

</div>

</div>

</div>

</div>

<!-- ========= END OF PART 1 ========= -->

<!-- Part 2 starts from Tab 3 -->

<script>
CKEDITOR.replace('editor',{
    height:250
});
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>



<!-- ========================================= -->
<!-- TAB 3 : LIST WITH SEARCH & PAGINATION -->
<!-- ========================================= -->

<<!-- ================= TAB 3 ================= -->
<div class="tab-pane fade" id="tab3">

<div class="card shadow mt-3">

<div class="card-header bg-primary text-white">
<h5 class="mb-0">
<i class="bi bi-people-fill"></i>
Employee List
</h5>
</div>

<div class="card-body">


<!-- ================= Search Filters ================= -->

<div class="row g-2 mb-3">

<div class="col-md-3">
<div class="input-group">
<input
type="text"
id="searchName"
class="form-control"
placeholder="Search Name">

<span class="input-group-text">
🔍
</span>
</div>
</div>

<div class="col-md-2">
<div class="input-group">
<input
type="text"
id="searchCode"
class="form-control"
placeholder="Search Code">

<span class="input-group-text">
🔍
</span>
</div>
</div>

<div class="col-md-2">
<select class="form-select" id="userType">
<option value="">User Type</option>
<option>Doctor</option>
<option>Staff</option>
<option>Consultant</option>
<option>Nurse</option>
</select>
</div>

<div class="col-md-2">
<select class="form-select" id="department">
<option value="">Department</option>
<option>NURSING</option>
<option>PATHOLOGY</option>
<option>NEUROLOGY</option>
<option>OUTSOURCE MAINTENANCE</option>
<option>RADIATION ONCOLOGY</option>
<option>SURGICAL ONCOLOGY</option>
<option>ULTRASOUND</option>
<option>CARDIOLOGY</option>
<option>PHARMACY</option>
</select>
</div>

<div class="col-md-2">
<select class="form-select" id="status">
<option value="">Status</option>
<option>Confirmed</option>
<option>Trainee</option>
<option>Regular</option>
<option>Probationary</option>
<option>Contract</option>
</select>
</div>

<div class="col-md-1">
<button class="btn btn-primary w-100"
onclick="filterTable()">
Search
</button>
</div>

</div>
<!-- ================= Table ================= -->

<div class="table-responsive">

<table class="table table-hover table-bordered align-middle">

<thead class="table-primary">

<tr>

<th>Name</th>

<th>Code</th>

<th>User Type</th>

<th>Phone</th>

<th>Department</th>

<th>Status</th>

<th>Joining Date</th>

</tr>

</thead>

<tbody id="employeeTable">

<c:forEach var="emp" items="${employees}">

<tr>

    <td>${emp.name}</td>

    <td>${emp.code}</td>

    <td>${emp.type}</td>

    <td>${emp.phone}</td>

    <td>${emp.department}</td>

    <td>${emp.status}</td>

    <td>${emp.joining}</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

<!-- ================= Pagination ================= -->

<div class="d-flex justify-content-between align-items-center mt-3">

<div>

<button
class="btn btn-outline-primary btn-sm"
onclick="previousPage()">

Previous

</button>


<button
class="btn btn-outline-primary btn-sm"
onclick="nextPage()">

Next

</button>

</div>




</div>

</div>

</div>

</div>

<!-- ================= TAB 3 CSS ================= -->

<style>

#tab3 .card{
border-radius:12px;
}

#tab3 table{

font-size:14px;

}

#tab3 thead{

background:#0d6efd;
color:white;

}

#tab3 tbody tr:hover{

background:#eef6ff;

}

#tab3 .form-control{

height:40px;

}

#tab3 .form-select{

height:40px;

}

#tab3 .input-group-text{

background:white;

}

#tab3 .btn{

border-radius:6px;

}

</style>
<script>

function filterTable(){

    let name = document.getElementById("searchName").value.toLowerCase();
    let code = document.getElementById("searchCode").value.toLowerCase();
    let type = document.getElementById("userType").value.toLowerCase();
    let dept = document.getElementById("department").value.toLowerCase();
    let status = document.getElementById("status").value.toLowerCase();

    let table = document.getElementById("employeeTable");
    let rows = table.getElementsByTagName("tr");

    for(let i=0;i<rows.length;i++){

        let cols = rows[i].getElementsByTagName("td");

        if(cols.length==0)
            continue;

        let empName = cols[0].innerText.toLowerCase();
        let empCode = cols[1].innerText.toLowerCase();
        let empType = cols[2].innerText.toLowerCase();
        let empDept = cols[4].innerText.toLowerCase();
        let empStatus = cols[5].innerText.toLowerCase();

        let show = true;

        if(name!="" && !empName.includes(name))
            show=false;

        if(code!="" && !empCode.includes(code))
            show=false;

        if(type!="" && empType!=type)
            show=false;

        if(dept!="" && empDept!=dept)
            show=false;

        if(status!="" && empStatus!=status)
            show=false;

        rows[i].style.display = show ? "" : "none";
    }
}

</script>
<script>

document.getElementById("searchName").addEventListener("keyup",filterTable);

document.getElementById("searchCode").addEventListener("keyup",filterTable);

document.getElementById("userType").addEventListener("change",filterTable);

document.getElementById("department").addEventListener("change",filterTable);

document.getElementById("status").addEventListener("change",filterTable);

</script>
<!-- ================= TAB 4 ================= -->

<div class="tab-pane fade" id="tab4">

    <div class="card p-4">

        <h4 class="mb-3">Prefix Master</h4>

        <!-- Save Form -->
        <form action="${pageContext.request.contextPath}/prefix" method="post">

            <div class="row">

                <div class="col-md-3">
                    <label>Prefix</label>
                    <input type="text"
                           name="prefix"
                           class="form-control"
                           placeholder="Enter Prefix"
                           required>
                </div>

                <div class="col-md-3">
                    <label>Gender</label>
                    <input type="text"
                           name="gender"
                           class="form-control"
                           placeholder="Enter Gender"
                           required>
                </div>

                <div class="col-md-3">
                    <label>Prefix Of</label>
                    <input type="text"
                           name="prefixOf"
                           class="form-control"
                           placeholder="Enter Prefix Of"
                           required>
                </div>

                <div class="col-md-3 d-flex align-items-end">

                    <button type="submit"
                            class="btn btn-success me-2">
                        Save
                    </button>

                </div>

            </div>

        </form>

        <hr>

        <table class="table table-bordered table-hover">

            <thead class="table-primary">

                <tr>
                    <th>ID</th>
                    <th>Prefix</th>
                    <th>Gender</th>
                    <th>Prefix Of</th>
                    <th>Action</th>
                </tr>

            </thead>

            <tbody>

                <c:forEach var="prefix" items="${prefixList}">

                    <tr>

                        <td>${prefix.id}</td>

                        <td>${prefix.prefix}</td>

                        <td>${prefix.gender}</td>

                        <td>${prefix.prefixOf}</td>

                        <td>

                            
<a href="${pageContext.request.contextPath}/prefix?action=delete&id=${prefix.id}"
   class="btn btn-danger btn-sm"
   onclick="return confirm('Are you sure you want to delete this record?');">
    Delete
</a>

                        </td>

                    </tr>

                </c:forEach>

            </tbody>

        </table>

    </div>

</div>



<!-- ================= TAB 5 ================= -->

<div class="tab-pane fade" id="tab5">

    <div class="card p-4">

        <h4> Upload / Download</h4>

        <div class="row mb-3">

            <!-- LEFT SIDE: DOWNLOAD -->
            <div class="col-md-6">

                <a href="${pageContext.request.contextPath}/excel"
                   class="btn btn-success">
                    Download Excel
                </a>

                <a href="${pageContext.request.contextPath}/template"
                   class="btn btn-primary ms-2">
                    Download Template
                </a>

            </div>

            <!-- RIGHT SIDE: UPLOAD -->
            <div class="col-md-6 d-flex justify-content-end">

                <form action="${pageContext.request.contextPath}/excel"
                      method="post"
                      enctype="multipart/form-data"
                      class="d-flex align-items-end gap-2">

                    <input type="file" name="file" class="form-control" required>

                    <button type="submit" class="btn btn-warning">
                        Upload File
                    </button>

                </form>

            </div>

        </div>

    </div>


<hr>

<table class="table table-bordered table-striped">

<thead class="table-success">

<table class="table table-bordered table-hover">

            <thead class="table-primary">

                <tr>
                    <th>ID</th>
                    <th>Prefix</th>
                    <th>Gender</th>
                    <th>Prefix Of</th>
                   
                </tr>

            </thead>

            <tbody>

                <c:forEach var="prefix" items="${prefixList}">

                    <tr>

                        <td>${prefix.id}</td>

                        <td>${prefix.prefix}</td>

                        <td>${prefix.gender}</td>

                        <td>${prefix.prefixOf}</td>

                       


                       

                    </tr>

                </c:forEach>

            </tbody>

        </table>

    </div>

</div>



<!-- ================= TAB 6 ================= -->

<div class="tab-pane fade" id="tab6">

    <div class="card p-6">

        <h4 class="mb-3">Prefix Master</h4>

        <!-- Save Form -->
        <form action="${pageContext.request.contextPath}/prefix" method="post">

            <div class="row">

                <div class="col-md-3">
                    <label>Prefix</label>
                    <input type="text"
                           name="prefix"
                           class="form-control"
                           placeholder="Enter Prefix"
                           required>
                </div>

                <div class="col-md-3">
                    <label>Gender</label>
                    <input type="text"
                           name="gender"
                           class="form-control"
                           placeholder="Enter Gender"
                           required>
                </div>

                <div class="col-md-3">
                    <label>Prefix Of</label>
                    <input type="text"
                           name="prefixOf"
                           class="form-control"
                           placeholder="Enter Prefix Of"
                           required>
                </div>

                <div class="col-md-3 d-flex align-items-end">

                    <button type="submit"
                            class="btn btn-success me-2">
                        Save
                    </button>

                </div>

            </div>

        </form>

        <hr>

        <table class="table table-bordered table-hover">

            <thead class="table-primary">

                <tr>
                    <th>ID</th>
                    <th>Prefix</th>
                    <th>Gender</th>
                    <th>Prefix Of</th>
                    <th>Action</th>
                </tr>

            </thead>

            <tbody>

                <c:forEach var="prefix" items="${prefixList}">

                    <tr>

                        <td>${prefix.id}</td>

                        <td>${prefix.prefix}</td>

                        <td>${prefix.gender}</td>

                        <td>${prefix.prefixOf}</td>

                        <td>

                            
<a href="${pageContext.request.contextPath}/prefix?action=delete&id=${prefix.id}"
   class="btn btn-danger btn-sm"
   onclick="return confirm('Are you sure you want to delete this record?');">
    Delete
</a>

                        </td>

                    </tr>

                </c:forEach>

            </tbody>

        </table>

    </div>

</div>





<!-- ================= TAB 7 ================= -->

<div class="tab-pane fade" id="tab7">

  <div class="card p-4 text-center">

    <h3>PDF Generation</h3>

    <p class="text-muted">
      Generate PDF dynamically from server data
    </p>

    <div id="pdfStatus" class="alert alert-info">
      Click button to generate PDF
    </div>

    <button class="btn btn-dark" onclick="generatePDF()">
      Generate PDF
    </button>

  </div>

</div>

<script>
function generatePDF() {

    document.getElementById("pdfStatus").innerHTML =
        "Generating PDF... please wait";

    fetch("${pageContext.request.contextPath}/generate-pdf", {
        method: "GET"
    })
    .then(response => response.blob())
    .then(blob => {

        const url = window.URL.createObjectURL(blob);

        const a = document.createElement("a");
        a.href = url;
        a.download = "report.pdf";
        document.body.appendChild(a);
        a.click();

        a.remove();

        document.getElementById("pdfStatus").innerHTML =
            "PDF generated successfully!";
    })
    .catch(err => {
        console.log(err);
        document.getElementById("pdfStatus").innerHTML =
            "Error generating PDF";
    });
}
</script>
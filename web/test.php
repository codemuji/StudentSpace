<?php
session_start();
include('configure.php');
DB::connect();
include('inc/check_access.php');
require_once('../vendor/autoload.php');

// Define the logo URL
define('LOGO_URL', 'https://tgctura.in/college-management-login/assets/images/tura_logo.jpg');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $student_id = $_POST['student_id'];
    $certificate_type = $_POST['certificate_type'];

    global $dbconn;

    $query = "SELECT s.*, ap.* 
              FROM student s
              LEFT JOIN academic_profiles ap ON s.id = ap.student_id
              WHERE s.id = ?";
    $stmt = $dbconn->prepare($query);
    $stmt->execute([$student_id]);
    $student = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($student) {
        if ($certificate_type === 'character') {
            $certificate_content = generateCharacterCertificateContent($student);
            $filename = 'character_certificate.pdf';
            $title = 'Character Certificate';
        } else {
            $certificate_content = generateTransferCertificateContent($student);
            $filename = 'transfer_certificate.pdf';
            $title = 'Transfer Certificate';
        }

        // Create new PDF document
        $pdf = new TCPDF('P', 'mm', 'A4', true, 'UTF-8', false);
        
        // Set document information
        $pdf->SetCreator('College Management System');
        $pdf->SetTitle($title);
        
        // Remove default header/footer
        $pdf->setPrintHeader(false);
        $pdf->setPrintFooter(false);
        
        // Set margins
        $pdf->SetMargins(20, 20, 20);
        $pdf->SetAutoPageBreak(true, 20);
        
        // Add a page
        $pdf->AddPage();

        // Add title at the top
        $pdf->SetFont('helvetica', '', 12);
        $pdf->Cell(0, 10, 'Character Certificate', 0, 1, 'L');
        $pdf->Line(20, $pdf->GetY(), 190, $pdf->GetY());
        $pdf->Ln(15);
        
        // Get the logo image
        $logo_data = @file_get_contents(LOGO_URL);
        if ($logo_data !== false) {
            $temp_file = tempnam(sys_get_temp_dir(), 'tcpdf_logo');
            file_put_contents($temp_file, $logo_data);
            
            // Get image dimensions
            list($width, $height) = getimagesize($temp_file);
            $ratio = $width / $height;
            
            // Calculate new dimensions
            $new_w = 25; // width in mm
            $new_h = $new_w / $ratio;
            
            // Position logo on the left
            $x = 20; // Left margin
            
            // Add image
            $pdf->Image($temp_file, $x, $pdf->GetY(), $new_w, $new_h);
            
            // Clean up
            unlink($temp_file);
            
            // Move down after logo
            $pdf->Ln($new_h + 10);
        }
        
        // Add the rest of the content
        $pdf->writeHTML($certificate_content, true, false, true, false, '');

        // Output the PDF
        $pdf->Output($filename, 'D');
        exit;
    }
}

function generateCharacterCertificateContent($student)
{
    $today = date('d-F-Y');
    $year = date('Y');
    $prevYear = $year - 1;
    $academicYear = $prevYear . '-' . substr($year, -2);
    $refNo = sprintf('TGC-TED-15/%s/%04d', $academicYear, $student['id']);
    
    return "
    <style>
        body { font-family: helvetica; font-size: 12pt; line-height: 1.5; }
        .college-name { font-size: 12pt; font-weight: normal; margin-bottom: 5px; }
        .college-address { font-size: 12pt; margin-bottom: 30px; }
        .ref-date { margin: 20px 0 30px 0; }
        .certificate-title { font-size: 12pt; font-weight: normal; margin: 30px 0; }
        .certificate-body { font-size: 12pt; margin: 30px 0; }
        .signature { margin-top: 100px; }
    </style>

    <div class='college-name'>TURA GOVERNMENT COLLEGE</div>
    <div class='college-address'>TURA - 794001<br>West Garo Hills, Meghalaya, India</div>

    <div class='ref-date'>
        Ref. No. {$refNo}<br>
        Date: {$today}
    </div>

    <div class='certificate-title'>CHARACTER CERTIFICATE</div>
    
    <div class='certificate-body'>
        <p>This is to certify that Shri/Smt. <strong>{$student['st_name']}</strong>, is a student of Class {$student['st_class']} of this Institution. He/She has appeared in the Higher Secondary School Leaving Certificate {$year}, conducted by Meghalaya Board of School Education held in March, {$year} and declared to have Passed in {$student['academic_status']} Division bearing Roll No. {$student['st_rollno']}.</p>
        
        <p>While a student of this institution, nothing adverse is known against his/her conduct and moral character.</p>
        
        <p>I wish him/her success in future life.</p>
    </div>
    
    <div class='signature'>
        (T. D. Marak)<br>
        Principal,<br>
        Tura Govt. College, Tura
    </div>";
}

function generateTransferCertificateContent($student)
{
    $today = date('d-m-Y');
    return "
    <style>
        body { font-family: helvetica; font-size: 12pt; line-height: 1.5; }
        .college-name { font-size: 12pt; font-weight: normal; margin-bottom: 5px; }
        .college-address { font-size: 12pt; margin-bottom: 30px; }
        .certificate-title { font-size: 12pt; font-weight: normal; margin: 30px 0; }
        .certificate-body { font-size: 12pt; margin: 30px 0; }
        .student-info { margin: 20px 0; }
        .signature { margin-top: 100px; }
    </style>

    <div class='college-name'>TURA GOVERNMENT COLLEGE</div>
    <div class='college-address'>TURA - 794001<br>West Garo Hills, Meghalaya, India</div>

    <div class='certificate-title'>TRANSFER CERTIFICATE</div>
    <div>Reference No: TC-{$student['id']}-" . date('Y') . "</div>

    <div class='certificate-body'>
        <div class='student-info'>
            This is to certify that <strong>{$student['st_name']}</strong><br>
            Roll No: {$student['st_rollno']}<br>
            Class: {$student['st_class']}<br>
            Batch: {$student['st_batch']}
        </div>

        <p>was a bonafide student of this college. He/She has been granted this Transfer Certificate at his/her request for further studies.</p>

        <p><strong>Academic Details:</strong><br>
        Academic Status: {$student['academic_status']}<br>
        CGPA: {$student['cgpa']}<br>
        Attendance: {$student['attendance_percentage']}%</p>

        <p>During his/her stay in the college, his/her conduct and character were found to be <strong>GOOD</strong>.</p>

        <p>Date of Issue: {$today}</p>
    </div>

    <div class='signature'>
        Principal<br>
        Tura Govt. College, Tura
    </div>";
}
?>

<!DOCTYPE html>
<html lang="en">
<?php include('inc/header.php'); ?>

<body>
    <?php include('inc/preloader.php'); ?>
    <div id="main-wrapper">
        <?php include('inc/top_menu.php'); ?>
        <?php include('inc/main_menu.php'); ?>

        <div class="page-wrapper">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-body">
                                <h4 class="card-title">Generate Certificate</h4>
                                <!-- Unified Certificate Generation Form -->
                                <form method="POST" action="">
                                    <div class="form-group">
                                        <label for="certificate_type">Select Certificate Type:</label>
                                        <select class="form-control" id="certificate_type" name="certificate_type" required>
                                            <option value="character">Character Certificate</option>
                                            <option value="transfer">Transfer Certificate</option>
                                        </select>
                                    </div>
                                    <div class="form-group">
                                        <label for="student_id">Enter Student ID:</label>
                                        <input type="text" class="form-control" id="student_id"
                                            name="student_id" required>
                                    </div>
                                    <button type="submit" class="btn btn-primary">
                                        Generate Certificate
                                    </button>
                                </form>

                                <hr>
                                <h5>Student List</h5>
                                <table class="table table-bordered table-striped">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Name</th>
                                            <th>Roll No</th>
                                            <th>Class</th>
                                            <th>Batch</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php
                                        global $dbconn;
                                        $stmt = $dbconn->query("SELECT id, st_name, st_rollno, st_class, st_batch FROM student");
                                        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                                            echo "
                                            <tr>
                                                <td>{$row['id']}</td>
                                                <td>{$row['st_name']}</td>
                                                <td>{$row['st_rollno']}</td>
                                                <td>{$row['st_class']}</td>
                                                <td>{$row['st_batch']}</td>
                                            </tr>";
                                        }
                                        ?>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <?php include('inc/footer.php'); ?>
    </div>
</body>
 
</html>
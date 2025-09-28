<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Spring MVC CRUD</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background: #ffffff;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            text-align: center;
            width: 100%;
            max-width: 650px;
            animation: fadeIn 1s ease-out;
        }
        .spring-logo {
            width: 150px;
            margin-bottom: 20px;
        }
        h1 {
            font-size: 2.8rem;
            font-weight: 600;
            color: #343a40;
            margin-bottom: 20px;
        }
        p.lead {
            font-size: 1.2rem;
            color: #6c757d;
            margin-bottom: 30px;
        }
        .btn {
            margin: 10px;
            padding: 15px 30px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 30px;
            transition: all 0.3s ease-in-out;
            border: none;
        }
        .btn-success {
            background: linear-gradient(90deg, #28a745, #34d058);
            color: white;
        }
        .btn-primary {
            background: linear-gradient(90deg, #007bff, #00aaff);
            color: white;
        }
        .btn-danger {
            background: linear-gradient(90deg, #dc3545, #ff5f5f);
            color: white;
        }
        .btn-info {
            background: linear-gradient(90deg, #17a2b8, #3c9f9f);
            color: white;
        }
        .btn-warning {
            background: linear-gradient(90deg, #ffc107, #ffcc33);
            color: white;
        }
        .btn:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 25px rgba(0, 0, 0, 0.2);
        }
        .btn:active {
            transform: translateY(2px);
            box-shadow: none;
        }

        @keyframes fadeIn {
            0% {
                opacity: 0;
                transform: translateY(20px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <img src="https://docs.spring.io/spring-framework/reference/_/img/spring-logo.svg" alt="Spring Logo" class="spring-logo">
        <h1 class="mb-4">Spring MVC CRUD Operations</h1>
        <p class="lead">Perform CRUD operations seamlessly with our Spring MVC-based application.</p>
        <div>
            <a href="insert.jsp" class="btn btn-success">Insert Record</a>
            <a href="findbyid.jsp" class="btn btn-primary">Find Record By ID</a>
            <a href="deletebyid.jsp" class="btn btn-danger">Delete Record By ID</a>
            <a href="fall" class="btn btn-info">Find All Records</a>
            <a href="dall" class="btn btn-warning">Delete All Records</a>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

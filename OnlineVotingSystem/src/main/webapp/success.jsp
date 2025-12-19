<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vote Success</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #4CAF50, #2196F3);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
        margin: 0;
    }
    .container {
        backdrop-filter: blur(6px);
        padding: 40px;
        border-radius: 12px;
        text-align: center;
        animation: fadeIn 1s ease;
    }
    h1 {
        font-size: 32px;
        font-weight: bold;
        margin-bottom: 20px;
    }
    .tick {
        font-size: 80px;
        color: #00FF88;
        animation: scaleUp 0.8s ease;
    }
    .logout-btn {
        background-color: #ff3b3b;
        color: white;
        padding: 12px 25px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 18px;
        transition: 0.3s;
        margin-top: 20px;
        text-decoration: none;
        display: inline-block;
    }
    .logout-btn:hover {
        background-color: darkred;
        transform: scale(1.05);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    @keyframes scaleUp {
        0% { transform: scale(0.1); opacity: 0; }
        100% { transform: scale(1); opacity: 1; }
    }
</style>
</head>

<body>

<div class="container">
    <div class="tick">✔</div>
    <h1>Your vote has been successfully casted!</h1>
    <p style="font-size: 20px">Thank you for participating </p>

    <a href="LogoutServlet" class="logout-btn">Logout</a>
</div>

<script>
    // Optional success sound effect
    const audio = new Audio('https://assets.mixkit.co/sfx/preview/mixkit-correct-answer-reward-952.mp3');
    audio.play();
</script>

</body>
</html>

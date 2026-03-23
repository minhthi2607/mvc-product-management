<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            width: 100%;
            max-width: 700px;
        }

        .card {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .header h1 {
            color: #667eea;
            font-size: 2.5em;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .header .subtitle {
            color: #888;
            font-size: 1.1em;
        }

        .product-details {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
        }

        .detail-row {
            display: flex;
            padding: 20px 0;
            border-bottom: 1px solid #e0e0e0;
            transition: all 0.3s ease;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-row:hover {
            background: rgba(102, 126, 234, 0.05);
            padding-left: 10px;
            border-radius: 8px;
        }

        .detail-label {
            font-weight: 600;
            color: #667eea;
            width: 150px;
            font-size: 1.1em;
        }

        .detail-value {
            flex: 1;
            color: #333;
            font-size: 1.1em;
            word-wrap: break-word;
        }

        .price-value {
            color: #28a745;
            font-weight: 700;
            font-size: 1.3em;
        }

        .btn-container {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 15px 35px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1em;
            transition: all 0.3s ease;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
        }

        .btn-secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
            transform: translateY(-2px);
        }

        .icon {
            margin-right: 8px;
        }

        @media (max-width: 600px) {
            .card {
                padding: 25px;
            }

            .header h1 {
                font-size: 2em;
            }

            .detail-row {
                flex-direction: column;
                gap: 8px;
            }

            .detail-label {
                width: 100%;
            }

            .btn-container {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <div class="header">
                <h1>📦 Product Details</h1>
                <p class="subtitle">View complete product information</p>
            </div>

            <div class="product-details">
                <div class="detail-row">
                    <div class="detail-label">
                        <span class="icon">🏷️</span> Name:
                    </div>
                    <div class="detail-value">
                        ${requestScope["product"].getName()}
                    </div>
                </div>

                <div class="detail-row">
                    <div class="detail-label">
                        <span class="icon">📝</span> Description:
                    </div>
                    <div class="detail-value">
                        ${requestScope["product"].getDescription()}
                    </div>
                </div>

                <div class="detail-row">
                    <div class="detail-label">
                        <span class="icon">💰</span> Price:
                    </div>
                    <div class="detail-value price-value">
                        $${requestScope["product"].getPrice()}
                    </div>
                </div>
            </div>

            <div class="btn-container">
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">
                    ← Back to Product List
                </a>
                <a href="${pageContext.request.contextPath}/products?action=edit&id=${requestScope['product'].getId()}" class="btn btn-secondary">
                    ✏️ Edit Product
                </a>
            </div>
        </div>
    </div>
</body>
</html>

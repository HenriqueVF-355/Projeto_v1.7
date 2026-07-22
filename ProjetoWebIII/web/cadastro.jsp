<%-- 
    Document   : login
    Created on : 30 de jun. de 2026, 20:51:32
    Author     : henri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <style>
            *{
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: "Arial", sans-serif;
            }
            
            body{
                background-color: #0d0d0d;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            
            .Container {
                background: rgba(255,255,255,0.1);
                padding: 40px;
                border-radius: 15px;
                box-shadow: 0 0 15px rgba(255, 255, 255, 0.5);
                width: 320px;
                text-align: center;
            }
            h2{
                color: white;
                margin-bottom: 20px;
                size: 18px;
            }
            
            .input-box{
                position: relative;
                margin: 20px 0;
            }
            
            .input-box input{
                width: 100%;
                padding: 12px 15px;
                background: none;
                border: none;
                outline: none;
                color: #fff;
                font-size: 18px;
                border-bottom: 2px solid #4169e1;
                transition: 0.4s;
            }
            
            .input-box span{
                position: absolute;
                top: 50%;
                left: 15px;
                color: rgba(255,255,255,0.5);
                font-size: 16px;
                pointer-events: none;
                transition: 0.4s;
                transform: translateY(-50%);
            }
            
            .input-box input:focus + span,
            .input-box input:not(:placeholder-shown) + span {
                top: 5px;
                font-size: 12px;
                color: orange;
            }
            
            .submit-btn{
                background: orange;
                border: none;
                padding: 12px 30px;
                border-radius: 25px;
                color: #000;
                font-weight: bold;
                cursor: pointer;
                transition: 0.4s;
                margin-top: 10px;
            }
            
            .submit-btn{
                background: orange;
                color: white;
            }
            
            .cadastro{
                margin-top: 20px;
            }
            
            p{
                color: white;
            }
            
            a{
                color: white;
                text-decoration: none;
            }
            
            a:hover{
                color: blue;
            }
            
        </style>
    </head>
    <body>
        <form action="cadastro.jsp" method="post" class="Container">
            <h2>Cadastro</h2>
            <div class="input-box">
                <input id="cpf" name="cpf" type="text" placeholder="" required=""><!-- comment -->
                <span>CPF</span>
            </div>
            <div class="input-box">
                <input id="usuario" name="usuario" type="text" placeholder="" required=""><!-- comment -->
                <span>Nome Completo</span>
            </div>
            <div class="input-box">
                <input id="email" name="email" type="text" placeholder="" required=""><!-- comment -->
                <span>Email</span>
            </div>
            <div class="input-box">
                <input id="senha" name="senha" type="password" placeholder="" required=""><!-- comment -->
                <span>Criar Senha</span>
            </div>
            <div class="input-box">
                <input id="confirmarsenha" name="confirmarsenha" type="password" placeholder="" required=""><!-- comment -->
                <span>Confirmar Senha</span>
            </div>
            <% 
               if (request.getMethod().equalsIgnoreCase("POST")) { 
               
               String senha = request.getParameter("senha");
               String confirmarsenha = request.getParameter("confirmarsenha");
                
               
               if (senha.length()<=8) {
                    out.println("<p>A senha deve conter no mínimo 8 dígitos</p>");
                }else if(!senha.matches(".*\\d.*")){
                    out.println("<p>A senha deve conter pelo menos um número</p>");
                }else if (!senha.matches(".*[^a-zA-Z0-9].*")) {
                    out.println("<p>A senha deve conter pelo menos um caractere especial.</p>");
                }else if (!senha.equals(confirmarsenha)) {
                    out.println("<p>As senhas não são iguais.</p>");
                }else{
                response.sendRedirect("login.jsp");
                }
            }
                
            %>
    </body>
            
            <button class="submit-btn">Criar Conta</button>
            <div class="cadastro">
                <p>Já tem uma conta?<a href="login.jsp">Clique Aqui!</a>
            </div>
        </form>
    </body>
</html>
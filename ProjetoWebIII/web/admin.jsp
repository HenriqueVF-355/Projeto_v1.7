xc<%-- 
    Document   : admin1
    Created on : 30 de jun. de 2026, 15:53:25
    Author     : QI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import ="java.text.SimpleDateFormat,java.util.Date" %>
<%@page import ="Modelo.Buraco"%>
<!DOCTYPE html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device=width, initial=scale=1.0">
    <title></title>
    <style>
        :root {
        --sucess:#16a34a;
        --danger:#dc2626;
        --orange:#ffa500;
        --cinzac:#dcdcdc;
        --azul:#4169e1;
        --cinza:#3c3c3c;
        }
        
        *{
            margin:0;
            padding:0;
            box-sizing: border-box;
            font-family: Segoe UI, sans-serif;
        }
        
        body {
           background: var(--azul);
           display: flex; 
        }
        
        .sidebar{
            width: 250px;
            height: 100vh;
            background: var(--cinza);
            color: white;
            position: fixed;
            left: 0;
            top:0;
        }
        
        .logo img {
            width: 250px;
            height: auto;
        }
        
        .menu{
            list-style: none;
        }
        
        .menu li{
            padding: 15px 20px;
            cursor: pointer;
            transition: .3s;
        }
        
        .menu li:hover{
            background: #374151;
        }
        
        .menu li.active{
              background: #515151;
        }
        
        .user{
            text-decoration: none;
            color:white
        }
          
        .main{
            margin-left: 250px;
            width: calc(100% - 250px);
            padding: 25px;
        }
        
        .header{
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }
        
        header h1{
            color: black;
        }
        
        ul{
            list-style: none;
            padding: 0;
            margin-bottom: 20px; 
        }
        
        button{
            border: solid white;
            background: white;
        }
        
        .S{
            display: block;
            margin-bottom: 10px;
        }
        
        .sair{
            background: white;
            padding: 10px 15px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        a{
            text-decoration: none;
        }
        
        .cards{
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card{
            background: var(--cinzac);
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .adicionar{
            background: var(--cinzac);
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .adicionar:hover{
            background: green;
        }
        
        .excluir:hover{
            background: red;
        }
        
        .excluir{
            background: var(--cinzac);
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .adicionar img{
            border-radius: 12px;
            width: 200px;
            height: 120px;
        }
        
        .excluir img{
            border-radius: 12px;
            width: 200px;
            height: 120px;
        }
        
        .card h3{
            color: black;
            font-size: 14px;
            margin-bottom: 10px;
        }
        
        .card .value{
            font-size: 28px;
            font-weight: bold;
        }
        
        .green{color: var(--sucess)}
        .orange{color: var(--orange)}
        .red{color: red}
        
        .panel{
            background: var(--cinzac);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .panel-title{
            margin-bottom: 15px;
            color: black;
        }
        
        table{
            width: 100%;
            border-collapse: collapse;
        }
        
        th{
            background: var(--orange);
            color: white;
            text-align: left;
            padding: 12px
        }
        
        td{
           padding: 12px;
           border-bottom: 1px solid #e5e7eb;
        }
        
        @media (max-width:768px) {
            .sidebar{
                width: 100%;
                height: auto;
                position: relative;
            }
            .main{
                margin-left: 0;
                width: 100%;
            }
            body{
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo"><img src="imgs/viacerta.png"></div>  
        <ul class="menu">
            <li><a class="user" href="reclamacoes.jsp">Reclamações</a></li>
            <li><a class="user" href="usuarios.jsp">Usuários</a></li>
            <li><a class="user" href="obras.jsp">Obras</a></li>
            <li><a class="user" href="financeiro.jsp">Financeiro</a></li>
            <li class="active">Administradores</li>
        </ul>
    </div> 
    <div class="main">
        <div class="header">
            <h1> Funcionários e Administradores do Sistema </h1>
            <div class="sair"><a href="login.jsp">Sair</a></div>
        </div>
    <div class="cards">
        <div class="card">
            <h3> Administradores Chefes </h3>
            <div class="value">2</div>
        </div>
        <div class="adicionar">
            <div><img src="imgs/adicionar.png" alt="adicionar"></div>
        </div> 
        <div class="card">
            <h3> Reclamações Intermediárias </h3>
            <div class="value orange">26</div>
        </div> 
        <div class="excluir">
            <div><img src="imgs/excluir.png" alt="excluir"></div>
        </div>                               
     </div>
        <%
        Buraco b1;
        b1 = new Buraco(5, "Pedro Pezzi", "Panazzolo", "01/07/2026", "Em frente ao ginásio de esportes", "", 4);
        Buraco b2;
        b2 = new Buraco(6, "Matteo Gianella", "Santa Catarina", "30/06/2026", "Impossível não ver", "Dificuldade para atravessar", 4);
        Buraco b3;
        b3 = new Buraco(7, "Vitorio Fabris", "Pioneiro", "07/07/2026", "Na frente da quadra de fut 7", "Dificuldade para estacionar", 5);
        %>
    <div class="panel">
        <h2 class="panel-title"> Ultimas Reclamações</h2>
        <table> 
            <thead> 
                <tr>
                    <th>ID</th>
                    <th>Rua</th>
                    <th>Bairro</th>
                    <th>Ponto de Referência</th>
                    <th>Observação</th>
                    <th>ID do Usuário</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><%=b1.getId()%></td> 
                    <td><%=b1.getRua()%></td> 
                    <td><%=b1.getBairro()%></td> 
                    <td><%=b1.getPontoReferencia()%></td>
                    <td><%=b1.getObservacao()%><td>
                    <td><%=b1.getIdusuario()%></td> 
                </tr>
                <tr>
                    <td><%=b2.getId()%></td> 
                    <td><%=b2.getRua()%></td> 
                    <td><%=b2.getBairro()%></td> 
                    <td><%=b2.getPontoReferencia()%></td>
                    <td><%=b2.getObservacao()%><td>
                    <td><%=b2.getIdusuario()%></td> 
                </tr>
                <tr>
                    <td><%=b3.getId()%></td> 
                    <td><%=b3.getRua()%></td> 
                    <td><%=b3.getBairro()%></td>
                    <td><%=b3.getPontoReferencia()%></td>
                    <td><%=b3.getObservacao()%><td>
                    <td><%=b3.getIdusuario()%></td> 
                </tr>
            </tbody>
        </table>
    </div>
        <%
        Buraco c1;
        c1 = new Buraco(1, "Avenida Rio Branco", "Rio Branco", "07/04/2026", "Na frente do Sacolão", "Parte da rua obstruída", 1);
        Buraco c2;
        c2 = new Buraco(2, "Julio de Castilhos", "Centro", "21/07/2025", "Proximo a Praça Dante", "", 2);
        Buraco c3;
        c3 = new Buraco(3, "Marcelino Ramos", "São Caetano", "13/07/2025", "Em frente a farmacia São João", "Pedestre tendo que passar pela rua", 3);
        Buraco c4;
        c4 = new Buraco (4, "Alexandre de Antoni", "Universitário", "04/03/2026", "Na frente de um terreno vazio", "", 2);
        %>
    <div class="panel">
        <h2 class="panel-title"> Notas da prefeitura: Concluídos</h2><!-- comment -->
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Rua</th>
                    <th>Bairro</th>
                    <th>Data</th>
                    <th>ID do Usuário</th> 
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><%=c1.getId()%></td> 
                    <td><%=c1.getRua()%></td> 
                    <td><%=c1.getBairro()%></td> 
                    <td><%=c1.getData()%></td>
                    <td><%=c1.getIdusuario()%></td> 
                </tr>
                <tr>
                    <td><%=c2.getId()%></td> 
                    <td><%=c2.getRua()%></td> 
                    <td><%=c2.getBairro()%></td> 
                    <td><%=c2.getData()%></td>
                    <td><%=c2.getIdusuario()%></td>    
                </tr>
                 <tr>
                    <td><%=c3.getId()%></td> 
                    <td><%=c3.getRua()%></td> 
                    <td><%=c3.getBairro()%></td> 
                    <td><%=c3.getData()%></td>
                    <td><%=c3.getIdusuario()%></td> 
                 </tr>
                 <tr>
                    <td><%=c4.getId()%></td> 
                    <td><%=c4.getRua()%></td> 
                    <td><%=c4.getBairro()%></td> 
                    <td><%=c4.getData()%></td>
                    <td><%=c4.getIdusuario()%></td> 
                 </tr>
            </tbody>
        </table>
    </div>
        <div class="admin">
            <ul>
                <li class="S">Servidor: <%= request.getServerName()%></li>
                <li class="S">IP: <%= request.getRemoteAddr () %></li>
                <% SimpleDateFormat sdf= new SimpleDateFormat("dd/MM/yyyy"); %>
                <li class="S">Hora atual: <%=java.util.Calendar.getInstance().getTime()%></li>
                <li class="S">Dia: <%= sdf.format(new Date()) %></li>
            </ul>
        </div>
    </div> 
</body>
</html>
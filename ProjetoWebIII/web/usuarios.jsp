<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import ="java.text.SimpleDateFormat,java.util.Date" %>
<!DOCTYPE html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device=width, initial=scale=1.0">
    <title>ERP de Vendas e Estoque</title>
    <style>
        :root {
        --primary:#2563eb;
        --sucess:#16a34a;
        --warning:#f59e0b;
        --danger:#dc2626;
        --dark:#1f2937;
        --light:#f3f4f6;
        --white:#ffffff;
        --orange:#ffa500;
        --cinzac:#dcdcdc;
        --cinza:#666666;
        --vermelho:#cd0c36;
        --black:#000000;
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
                   
          
          .header h1{
              color: #000000;
              
          }
          
           ul{
            list-style: none;
            padding: 0;
            margin-bottom: 20px; 
        }
        
        .sair{
            background: white;
            padding: 10px 15px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .s{
            color: blue;
        }
        
        a{
            text-decoration: none;
            color: white;
        }
        
    
          .user{
              background: white;
              padding: 10px 15px;
              border-radius: 8px;
              box-shadow: 0 2px 8px rgba(0, 0, 0.08);           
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
              box-shadow: 0 2px 8px rgba(0,0,0,.08);
          }
          .card h3{
              color: var(--dark);
              font-size: 14px;
              margin-bottom: 10p;  
          }
          .card .value{
              font-size: 28px;
              font-weight: bold;
          }
          .blue{color: var(--primary);}
          .green{color: var(--sucess);}
          .orange{color: var(--warning);}
          .red{color: var(--danger);}
             
            .panel{
                 background: var(--cinzac);
                 border-radius: 12px;
                 padding: 20px;
                 margin-bottom: 25px;
                 box-shadow: 0 2px 8px rgba(0,0,0,.8);      
             }
             .painel-notas{
             display: none;
             }
             
             
             .panel-title{
                 margin-bottom: 15px;
                 color: #111827;
             }
             
             table{
                 width: 100%;
                 border-collapse: collapse;   
             }
             th{
                 background: var(--orange);
                 color: white;
                 text-align: left;
                 padding: 12px;
             }
             td{
                 padding: 12px;
                 border-bottom: 1px solid #e5e7eb;
             }
             .status{
                 padding: 5px 10 px;
                 border-radius: 20px;
                 color: white;
                 font-size: 12px;
             }
             .concluido{
                 color: var(--sucess);
             }
             .andamento{
                 color: var(--warning);
             }
             
             .nao-analisado{ 
                  color: var(--danger);
                 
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
             a{
                 color: azul;
             }
             }
    
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo"><img src="imgs/viacerta.png"> </div> 
        <ul class="menu">
            <li><a href="reclamacoes.jsp">Reclamações</a></li>
            <li class="active">Usuários</a></li>
            <li><a href="obras.jsp">Obras</a></li>
            <li><a href="financeiro.jsp">Financeiro</a></li>
            <li><a href="admin.jsp">Administradores</a></li>
        </ul>
    </div> 
    <div class="main">
        <div class="header">
            <h1> Usuários </h1>
            <div class="sair"><a class="s" href="login.jsp">Sair</a></div>
        </div> 
    <div class="panel">
        <h2 class="panel-title"> Informações de Usuário </h2>
        <table> 
            <thead> 
                <tr>
                    <th> CPF </th>
                    <th> Nome Completo </th>
                    <th> CEP </th>
                    <th> Numero de Protocolo </th>
                    <th> Situação da Reclamação </th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td> 676.397.764-09 </td>
                    <td> Henrique Valim Ferreira </td>
                    <td> 95076-039 </td>
                    <td> PRT-2026-779802</td>
                    <td><span class="concluido"> Concluído </span></td>
                </tr>
                <tr>
                    <td> 026.499.253-02</td>
                    <td> Gabriela Almeida de Jesus </td>
                    <td> 95076-430 </td>
                    <td> PRT-2026-099671 </td>
                    <td><span class="concluido"> Concluído </span></td>
                </tr>
                <tr>
                    <td> 832.953.639-18</td>
                    <td> Laura Melchior </td>
                    <td> 97095-159 </td>
                    <td> PRT-2026-187690</td>
                    <td><span class="concluido"> Concluído </span></td>
                </tr>
                <tr>
                    <td> 648.853.871-58</td>
                    <td> Luis Carlos Olise</td>
                    <td> 93097-744 </td>
                    <td> PRT-2026-902099 </td>
                    <td><span class="andamento"> Em andamento </span></td>
                </tr>
           <tr>
                    <td> 656.423.839-77</td>
                    <td> Marcos Martinelli </td>
                    <td> 67909-090 </td>
                    <td> PRT-2026-000458 </td>
                    <td><span class="andamento"> Em andamento </span></td>
                </tr>
                  <tr>
                    <td> 676.930.142-08</td>
                    <td> Ariana Barboza</td>
                    <td> 87087-564 </td>
                    <td> PRT-2026-097146</td>
                    <td><span class="andamento"> Em andamento </span></td>
                </tr>
                <tr>
                    <td> 873.937.490-41</td>
                    <td> Luan Chemello Oliveira</td>
                    <td> 95138-000</td>
                    <td> PRT-2026-928279</td>
                    <td><span class="nao-analisado"> Ainda não Analisado </span></td>
                </tr>
                <tr>
                    <td> 259.001.245-44</td>
                    <td> Mateus Guzon Freitas</td>
                    <td> 16442-201 </td>
                    <td> PRT-2026-14735 </td>
                    <td><span class="nao-analisado"> Ainda não Analisado </span></td>
                </tr>
           <tr>
                    <td> 926.572.011-65</td>
                    <td> Fernanda Boff </td>
                    <td> 67909-090 </td>
                    <td> PRT-2026-926449 </td>
                    <td><span class="nao-analisado"> Ainda não Analisado </span></td>
                </tr>
            
            </tbody>
        </table>
    </div>
   </div> 
</body>

</html>
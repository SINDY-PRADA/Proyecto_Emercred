

<%@ page language="java" contentType="text/html; charset=UTF-8"

    pageEncoding="UTF-8" %>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>EMERCRED | Tu aliado en créditos</title>

    <link rel="icon" type="image/png"

        href="${pageContext.request.contextPath}/assets/img/Logo.png">

    <link rel="preconnect" href="https\://fonts.googleapis.com">

    <link rel="preconnect" href="https\://fonts.gstatic.com" crossorigin>

    <link href="https\://fonts.googleapis.com/css2?family=DM+Sans:wght\@400;500;600;700;800&family=Manrope:wght\@400;500;600;700;800&display=swap"

        rel="stylesheet">

    <style>

        :root {

            --navy: #092b50;

            --navy-dark: #061e39;

            --blue: #1268b3;

            --blue-light: #eaf4ff;

            --cyan: #4ba8e8;

            --text: #193653;

            --muted: #71849a;

            --white: #ffffff;

            --border: #e5edf5;

        }

        * {

            margin: 0;

            padding: 0;

            box-sizing: border-box;

        }

        html {

            scroll-behavior: smooth;

        }

        body {

            font-family: 'DM Sans', sans-serif;

            color: var(--text);

            background: white;

            overflow-x: hidden;

        }

        a {

            text-decoration: none;

        }

        /* =================================

           HEADER

        ================================= */

        .header {

            width: 100%;

            min-height: 94px;

            padding: 0 6%;

            display: flex;

            justify-content: space-between;

            align-items: center;

            background: #ffffff;
            border-bottom: 1px solid #e8edf2;
            box-shadow: 0 4px 18px rgba(25, 45, 65, .06);

            position: relative;

            z-index: 20;

        }

        .brand {
            display: flex;
            align-items: center;
            flex-shrink: 0;
        }

        .brand img {

            width: 205px;

            height: 75px;

            object-fit: contain;

            display: block;

        }

        .navigation {

            display: flex;

            align-items: center;

            gap: 35px;

        }

        .navigation a {

            color: #34465a;

            font-size: 14px;

            font-weight: 600;

            transition: .25s;

        }

        .navigation a:hover {

            color: #111f2e;

        }

        .menu-toggle {

            display: none;

            border: none;

            background: transparent;

            color: #34465a;

            font-size: 28px;

            cursor: pointer;

        }

        /* =================================

           HERO

        ================================= */

        .hero {

            min-height: 610px;

            padding: 70px 6% 85px;

            display: grid;

            grid-template-columns: .88fr 1.12fr;

            align-items: center;

            gap: 30px;

            position: relative;

            background:

                radial-gradient(ellipse at 85% 40%, #d9edff 0%, transparent 38%),

                linear-gradient(115deg, #ffffff 25%, #f4f9ff 100%);

            overflow: hidden;

        }

        .hero::before {

            content: "";

            position: absolute;

            width: 600px;

            height: 600px;

            border-radius: 50%;

            right: -220px;

            top: -260px;

            border: 1px solid rgba(40,130,210,.12);

            box-shadow:

                0 0 0 55px rgba(40,130,210,.035),

                0 0 0 110px rgba(40,130,210,.025);

        }

        .hero-content {

            max-width: 540px;

            position: relative;

            z-index: 3;

        }

        .eyebrow {

            display: inline-flex;

            align-items: center;

            gap: 10px;

            padding: 9px 15px;

            background: #e6f2ff;

            border-radius: 30px;

            color: #1764a8;

            font-size: 12px;

            font-weight: 800;

            letter-spacing: .5px;

            margin-bottom: 27px;

        }

        .eyebrow::before {

            content: "";

            width: 7px;

            height: 7px;

            background: #2196e2;

            border-radius: 50%;

        }

        .hero h1 {

            font-family: 'Manrope', sans-serif;

            color: var(--navy);

            font-size: clamp(54px, 6.3vw, 82px);

            line-height: 1.02;

            letter-spacing: -4px;

            font-weight: 800;

            margin-bottom: 20px;

        }

        .hero h1 span {

            color: #1878c6;

        }

        .hero h2 {

            font-family: 'Manrope', sans-serif;

            color: #24486c;

            font-size: 25px;

            line-height: 1.4;

            font-weight: 700;

            max-width: 510px;

            margin-bottom: 19px;

        }

        .hero-description {

            color: #6b7f94;

            font-size: 15px;

            line-height: 1.85;

            max-width: 465px;

            margin-bottom: 31px;

        }

        .hero-buttons {

            display: flex;

            align-items: center;

            gap: 22px;

            flex-wrap: wrap;

        }

        .primary-button {

            display: inline-flex;

            align-items: center;

            gap: 13px;

            padding: 16px 25px;

            color: white;

            background: linear-gradient(110deg, #1478c7, #075092);

            border-radius: 8px;

            font-size: 14px;

            font-weight: 700;

            box-shadow: 0 9px 22px rgba(9,80,145,.19);

            transition: .3s;

        }

        .primary-button:hover {

            transform: translateY(-3px);

            box-shadow: 0 13px 27px rgba(9,80,145,.25);

        }

        .primary-button span {

            font-size: 21px;

        }

        .secondary-button {

            color: #315779;

            font-size: 13px;

            font-weight: 700;

            display: inline-flex;

            align-items: center;

            gap: 8px;

        }

        .secondary-button:hover {

            color: var(--blue);

        }

        /* =================================

           FINTECH VISUAL

        ================================= */

        .hero-art {

            min-height: 430px;

            position: relative;

            display: flex;

            align-items: center;

            justify-content: center;

            z-index: 2;

        }

        .art-circle {

            position: absolute;

            width: 450px;

            height: 450px;

            background: linear-gradient(140deg, #c6e3ff, #eaf5ff);

            border-radius: 50%;

            opacity: .8;

        }

        .art-ring {

            position: absolute;

            width: 500px;

            height: 500px;

            border: 1px solid rgba(29,111,183,.17);

            border-radius: 50%;

        }

        .art-ring::before,

        .art-ring::after {

            content: "";

            position: absolute;

            border: 1px solid rgba(29,111,183,.12);

            border-radius: 50%;

        }

        .art-ring::before {

            inset: 25px;

        }

        .art-ring::after {

            inset: 55px;

        }

        .main-dashboard {

            width: 86%;

            max-width: 550px;

            min-height: 335px;

            padding: 24px;

            background: rgba(255,255,255,.97);

            border: 1px solid rgba(200,220,240,.9);

            border-radius: 17px;

            box-shadow: 0 30px 65px rgba(11,57,101,.19);

            position: relative;

            z-index: 3;

            transform: perspective(1000px) rotateY(-5deg) rotateX(2deg);

        }

        .dash-header {

            display: flex;

            align-items: center;

            justify-content: space-between;

            border-bottom: 1px solid #eaf0f6;

            padding-bottom: 17px;

        }

        .dash-brand {

            display: flex;

            align-items: center;

            gap: 9px;

            color: #1169b4;

            font-family: 'Manrope', sans-serif;

            font-size: 17px;

            font-weight: 800;

        }

        .dash-brand span {

            font-size: 22px;

        }

        .online {

            padding: 7px 11px;

            border-radius: 20px;

            background: #e8f8f1;

            color: #138b64;

            font-size: 10px;

            font-weight: 800;

        }

        .dash-label {

            margin: 20px 0 12px;

            color: #536e89;

            font-size: 12px;

            font-weight: 700;

        }

        .stats {

            display: grid;

            grid-template-columns: repeat(3,1fr);

            gap: 11px;

        }

        .stat {

            background: #f5f9fe;

            border: 1px solid #e5eef8;

            border-radius: 10px;

            padding: 13px 11px;

        }

        .stat small {

            display: block;

            color: #7c8da1;

            font-size: 10px;

            margin-bottom: 9px;

        }

        .stat strong {

            color: #123d6c;

            font-family: 'Manrope', sans-serif;

            font-size: 20px;

        }

        .stat .approved {

            color: #159b74;

        }

        .chart-title {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin: 23px 0 12px;

            color: #46647f;

            font-size: 11px;

            font-weight: 700;

        }

        .chart-title span:last-child {

            color: #1681ce;

        }

        .chart {

            height: 110px;

            display: flex;

            align-items: flex-end;

            justify-content: space-around;

            gap: 13px;

            padding: 10px 12px 0;

            border-bottom: 1px solid #dce9f5;

            background: repeating-linear-gradient(

                to bottom,

                transparent 0,

                transparent 26px,

                #edf3f9 27px

            );

        }

        .chart-bar {

            width: 9%;

            min-height: 15px;

            border-radius: 5px 5px 0 0;

            background: linear-gradient(to top, #1168b1, #68b9f4);

        }

        .chart-bar:nth-child(1) { height: 30%; }

        .chart-bar:nth-child(2) { height: 42%; }

        .chart-bar:nth-child(3) { height: 37%; }

        .chart-bar:nth-child(4) { height: 59%; }

        .chart-bar:nth-child(5) { height: 53%; }

        .chart-bar:nth-child(6) { height: 77%; }

        .chart-bar:nth-child(7) { height: 95%; }

        .floating-notification {

            position: absolute;

            z-index: 5;

            right: -2%;

            top: 13%;

            width: 190px;

            padding: 15px;

            display: flex;

            gap: 11px;

            align-items: center;

            background: white;

            border: 1px solid #e6eef7;

            border-radius: 12px;

            box-shadow: 0 13px 30px rgba(9,52,92,.12);

        }

        .notification-icon {

            width: 39px;

            height: 39px;

            display: flex;

            align-items: center;

            justify-content: center;

            flex-shrink: 0;

            color: #138d69;

            background: #e7f8f1;

            border-radius: 10px;

            font-size: 19px;

        }

        .floating-notification strong {

            display: block;

            font-size: 11px;

            color: #173b60;

        }

        .floating-notification small {

            display: block;

            font-size: 9px;

            color: #8494a6;

            margin-top: 4px;

        }

        .floating-shield {

            position: absolute;

            z-index: 4;

            bottom: 3%;

            left: 1%;

            width: 83px;

            height: 83px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 23px;

            background: linear-gradient(145deg, #1379c9, #073b70);

            color: white;

            font-size: 38px;

            box-shadow: 0 14px 30px rgba(7,60,110,.24);

            transform: rotate(-8deg);

        }

        .art-decoration {

            position: absolute;

            z-index: 1;

            right: 3%;

            bottom: 10%;

            color: #5aa8e6;

            font-size: 55px;

            opacity: .65;

        }

        /* =================================

           TRUST STRIP

        ================================= */

        .trust-strip {

            padding: 25px 6%;

            display: flex;

            justify-content: center;

            align-items: center;

            gap: 65px;

            background: #f6faff;

            border-top: 1px solid #edf3fa;

            border-bottom: 1px solid #edf3fa;

            flex-wrap: wrap;

        }

        .trust-item {

            display: flex;

            align-items: center;

            gap: 12px;

            color: #365b7c;

            font-size: 13px;

            font-weight: 700;

        }

        .trust-item span {

            color: #1477c3;

            font-size: 22px;

        }

        /* =================================

           BENEFICIOS

        ================================= */

        .benefits {

            padding: 85px 6%;

            text-align: center;

            background: white;

        }

        .section-kicker {

            color: #1476bf;

            font-size: 11px;

            font-weight: 800;

            letter-spacing: 2px;

            text-transform: uppercase;

            margin-bottom: 13px;

        }

        .section-title {

            font-family: 'Manrope', sans-serif;

            color: var(--navy);

            font-size: 34px;

            font-weight: 800;

            margin-bottom: 14px;

        }

        .section-description {

            max-width: 650px;

            margin: 0 auto 42px;

            color: #718399;

            font-size: 14px;

            line-height: 1.8;

        }

        .benefit-grid {

            max-width: 1200px;

            margin: auto;

            display: grid;

            grid-template-columns: repeat(4,1fr);

            gap: 20px;

        }

        .benefit-card {

            padding: 30px 22px;

            text-align: left;

            border: 1px solid #e6edf5;

            border-radius: 13px;

            background: white;

            transition: .3s;

        }

        .benefit-card:hover {

            transform: translateY(-7px);

            border-color: #b5d8f7;

            box-shadow: 0 16px 35px rgba(13,61,105,.08);

        }

        .benefit-icon {

            width: 53px;

            height: 53px;

            display: flex;

            align-items: center;

            justify-content: center;

            color: #1475bd;

            background: #eaf4ff;

            border-radius: 13px;

            font-size: 25px;

            margin-bottom: 23px;

        }

        .benefit-card h3 {

            font-family: 'Manrope', sans-serif;

            color: #143d66;

            font-size: 16px;

            margin-bottom: 11px;

        }

        .benefit-card p {

            color: #7a8da1;

            font-size: 13px;

            line-height: 1.8;

        }

        /* =================================

           ABOUT

        ================================= */

        .about {

            padding: 80px 8%;

            background: #f3f8fe;

        }

        .about-inner {

            max-width: 1150px;

            margin: auto;

            display: grid;

            grid-template-columns: .9fr 1.1fr;

            align-items: center;

            gap: 65px;

        }

        .about-decoration {

            min-height: 270px;

            display: flex;

            align-items: center;

            justify-content: center;

            position: relative;

            background: linear-gradient(145deg, #d6eaff, #eff7ff);

            border-radius: 22px;

            overflow: hidden;

        }

        .about-decoration::before {

            content: "";

            width: 220px;

            height: 220px;

            border-radius: 50%;

            background: #ffffff;

            opacity: .6;

            position: absolute;

        }

        .about-symbol {

            position: relative;

            z-index: 1;

            color: #1269ad;

            font-size: 100px;

        }

        .about-content .section-title {

            font-size: 31px;

            margin-bottom: 20px;

        }

        .about-content p {

            color: #718399;

            font-size: 14px;

            line-height: 1.9;

            margin-bottom: 15px;

        }

        .about-link {

            display: inline-flex;

            margin-top: 13px;

            color: #126db4;

            font-weight: 800;

            font-size: 13px;

            gap: 10px;

        }

        /* =================================

           FOOTER

        ================================= */

        .footer {

            background: linear-gradient(115deg, #061f3b, #083e70);

            color: white;

        }

        .footer-main {

            max-width: 1350px;

            margin: auto;

            padding: 45px 6%;

            display: grid;

            grid-template-columns: 240px 1fr 260px;

            gap: 35px;

            align-items: center;

        }

        .footer-logo img {

            width: 205px;

            max-height: 80px;

            object-fit: contain;

            filter: brightness(0) invert(1);

        }

        .footer-description {

            padding-left: 35px;

            border-left: 1px solid rgba(255,255,255,.35);

            color: #d5e5f4;

            font-size: 13px;

            line-height: 1.9;

        }

        .footer-links {

            display: flex;

            flex-direction: column;

            gap: 12px;

        }

        .footer-links strong {
            color: #ffffff;
            font-size: 13px;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }

        .contact-address {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            color: #d5e5f4;
            font-size: 12px;
            line-height: 1.8;
            margin-bottom: 8px;
        }

        .contact-address span {
            font-size: 18px;
            flex-shrink: 0;
        }

        .contact-address p {
            margin: 0;
        }

        .footer-links a {

            color: #d5e5f4;

            font-size: 12px;

            transition: .2s;

        }

        .footer-links a:hover {

            color: white;

        }

        .footer-bottom {

            border-top: 1px solid rgba(255,255,255,.18);

            padding: 18px 6%;

            display: flex;

            justify-content: space-between;

            align-items: center;

            gap: 15px;

            color: #c5d8eb;

            font-size: 11px;

        }

        /* =================================

           RESPONSIVE

        ================================= */

        @media(max-width: 1100px) {

            .header {

                padding: 0 3%;

            }

            .navigation {

                gap: 19px;

            }

            .brand {
                display: flex;
                align-items: center;
            }

            .brand img {

                width: 175px;

            }

            .hero {

                padding-left: 4%;

                padding-right: 4%;

            }

            .floating-notification {

                right: -1%;

            }

            .benefit-grid {

                grid-template-columns: repeat(2,1fr);

            }

        }

        @media(max-width: 800px) {

            .header {

                min-height: 82px;

                padding: 0 5%;

            }

            .brand {
                display: flex;
                align-items: center;
            }

            .brand img {

                width: 165px;

            }

            .menu-toggle {

                display: block;

            }

            .navigation {

                display: none;

                position: absolute;

                top: 82px;

                left: 0;

                width: 100%;

                padding: 25px 7%;

                background: white;

                flex-direction: column;

                align-items: flex-start;

                box-shadow: 0 12px 20px rgba(0,0,0,.08);

            }

            .navigation a {
                color: #36516d;
            }

            .navigation a:hover {
                color: var(--blue);
            }

            .navigation.show {

                display: flex;

            }

            .hero {

                grid-template-columns: 1fr;

                text-align: center;

                padding: 65px 7%;

            }

            .hero-content {

                margin: auto;

            }

            .hero-description {

                margin-left: auto;

                margin-right: auto;

            }

            .hero-buttons {

                justify-content: center;

            }

            .hero-art {

                width: 100%;

                max-width: 620px;

                margin: auto;

            }

            .trust-strip {

                gap: 25px;

            }

            .about-inner {

                grid-template-columns: 1fr;

                gap: 35px;

            }

            .about-content {

                text-align: center;

            }

            .footer-main {

                grid-template-columns: 1fr;

                text-align: center;

            }

            .footer-description {

                padding: 0;

                border: none;

            }

            .footer-links {

                align-items: center;

            }

        }

        @media(max-width: 520px) {

            .hero h1 {

                font-size: 52px;

                letter-spacing: -2px;

            }

            .hero h2 {

                font-size: 21px;

            }

            .hero-art {

                min-height: 330px;

            }

            .art-circle {

                width: 300px;

                height: 300px;

            }

            .art-ring {

                width: 330px;

                height: 330px;

            }

            .main-dashboard {

                width: 100%;

                padding: 15px;

                min-height: 280px;

            }

            .stat {

                padding: 10px 6px;

            }

            .stat strong {

                font-size: 16px;

            }

            .floating-notification {

                width: 155px;

                right: -4px;

                top: 2%;

                padding: 10px;

            }

            .floating-shield {

                width: 60px;

                height: 60px;

                font-size: 27px;

            }

            .trust-strip {

                flex-direction: column;

                align-items: flex-start;

                padding-left: 13%;

            }

            .benefits {

                padding: 65px 7%;

            }

            .section-title {

                font-size: 27px;

            }

            .benefit-grid {

                grid-template-columns: 1fr;

            }

            .footer-bottom {

                flex-direction: column;

                text-align: center;

            }

        }

    </style>

</head>

<body>

    <!-- HEADER -->

    <header class="header">

        <a href="#inicio" class="brand">

            <img

                src="${pageContext.request.contextPath}/assets/img/Logo.png"

                alt="EMERCRED">

        </a>

        <nav class="navigation" id="navigation">

            <a href="#inicio">Inicio</a>

            <a href="#nosotros">Nosotros</a>

            <a href="#servicios">Servicios</a>

            <a href="#beneficios">Beneficios</a>

            <a href="#contacto">Contacto</a>

        </nav>

        <button class="menu-toggle" id="menuToggle"

                type="button" aria-label="Abrir menú">

            &#9776;

        </button>

    </header>

    <main>

        <!-- HERO -->

        <section class="hero" id="inicio">

            <div class="hero-content">

                <span class="eyebrow">

                    PLATAFORMA DE GESTIÓN DE CRÉDITOS

                </span>

                <h1>

                    EMER<span>CRED</span>

                </h1>

                <h2>

                    Gestiona, evalúa y aprueba créditos

                    de forma eficiente y segura.

                </h2>

                <p class="hero-description">

                    Una solución tecnológica diseñada para facilitar

                    la administración de créditos en tu institución.

                    Centraliza la información, organiza los procesos

                    y mejora el seguimiento de cada solicitud.

                </p>

                <div class="hero-buttons">

                    <a class="primary-button"

                       href="${pageContext.request.contextPath}/login.jsp">

                        Ingresar al sistema

                        <span>&#8594;</span>

                    </a>

                    <a class="secondary-button" href="#nosotros">

                        Conocer EMERCRED

                        <span>&#8594;</span>

                    </a>

                </div>

            </div>

            <!-- COMPOSICIÓN VISUAL -->

            <div class="hero-art">

                <div class="art-circle"></div>

                <div class="art-ring"></div>

                <div class="main-dashboard">

                    <div class="dash-header">

                        <div class="dash-brand">

                            <span>&#128200;</span>

                            EMERCRED

                        </div>

                        <span class="online">

                            ● Plataforma

                        </span>

                    </div>

                    <div class="dash-label">

                        Resumen de gestión

                    </div>

                    <div class="stats">

                        <div class="stat">

                            <small>Solicitudes</small>

                            <strong>1.248</strong>

                        </div>

                        <div class="stat">

                            <small>Clientes</small>

                            <strong>892</strong>

                        </div>

                        <div class="stat">

                            <small>Aprobadas</small>

                            <strong class="approved">74%</strong>

                        </div>

                    </div>

                    <div class="chart-title">

                        <span>Actividad crediticia</span>

                        <span>Resumen visual</span>

                    </div>

                    <div class="chart">

                        <div class="chart-bar"></div>

                        <div class="chart-bar"></div>

                        <div class="chart-bar"></div>

                        <div class="chart-bar"></div>

                        <div class="chart-bar"></div>

                        <div class="chart-bar"></div>

                        <div class="chart-bar"></div>

                    </div>

                </div>

                <div class="floating-notification">

                    <div class="notification-icon">

                        &#10003;

                    </div>

                    <div>

                        <strong>Proceso organizado</strong>

                        <small>Seguimiento de solicitudes</small>

                    </div>

                </div>

                <div class="floating-shield">

                    &#128737;

                </div>

                <div class="art-decoration">

                    &#8599;

                </div>

            </div>

        </section>

        <!-- FRANJA DE CONFIANZA -->

        <section class="trust-strip">

            <div class="trust-item">

                <span>&#128274;</span>

                Seguridad de la información

            </div>

            <div class="trust-item">

                <span>&#128203;</span>

                Procesos organizados

            </div>

            <div class="trust-item">

                <span>&#128101;</span>

                Gestión por roles

            </div>

        </section>

        <!-- BENEFICIOS -->

        <section class="benefits" id="beneficios">

            <p class="section-kicker">

                Nuestra propuesta de valor

            </p>

            <h2 class="section-title">

                ¿Por qué elegir EMERCRED?

            </h2>

            <p class="section-description">

                Una plataforma diseñada para mejorar la organización,

                el control y el seguimiento de los procesos de crédito.

            </p>

            <div class="benefit-grid">

                <article class="benefit-card">

                    <div class="benefit-icon">

                        &#128274;

                    </div>

                    <h3>Seguridad de la información</h3>

                    <p>

                        Acceso controlado a la información de clientes

                        y operaciones mediante usuarios autorizados.

                    </p>

                </article>

                <article class="benefit-card">

                    <div class="benefit-icon">

                        &#9881;

                    </div>

                    <h3>Gestión eficiente</h3>

                    <p>

                        Organiza los procesos de registro,

                        evaluación y seguimiento de solicitudes.

                    </p>

                </article>

                <article class="benefit-card">

                    <div class="benefit-icon">

                        &#128101;

                    </div>

                    <h3>Acceso por roles</h3>

                    <p>

                        Cada usuario dispone de funciones

                        de acuerdo con sus responsabilidades.

                    </p>

                </article>

                <article class="benefit-card">

                    <div class="benefit-icon">

                        &#128196;

                    </div>

                    <h3>Seguimiento continuo</h3>

                    <p>

                        Consulta los estados y el historial

                        de los movimientos de cada solicitud.

                    </p>

                </article>

            </div>

        </section>

        <!-- NOSOTROS -->

        <section class="about" id="nosotros">

            <div class="about-inner">

                <div class="about-decoration">

                    <div class="about-symbol">

                        &#128188;

                    </div>

                </div>

                <div class="about-content">

                    <p class="section-kicker">

                        Conoce nuestra plataforma

                    </p>

                    <h2 class="section-title">

                        Tecnología al servicio de la gestión crediticia

                    </h2>

                    <p>

                        EMERCRED es una plataforma orientada a

                        centralizar y facilitar la administración

                        de procesos crediticios.

                    </p>

                    <p>

                        Permite gestionar clientes, registrar solicitudes,

                        organizar la evaluación de crédito y mantener

                        un seguimiento de los movimientos realizados

                        durante cada proceso.

                    </p>

                    <a href="#servicios" class="about-link">

                        Descubre nuestras funcionalidades

                        &#8594;

                    </a>

                </div>

            </div>

        </section>

        <!-- SERVICIOS -->

        <section class="benefits" id="servicios">

            <p class="section-kicker">

                Funcionalidades

            </p>

            <h2 class="section-title">

                Todo organizado en un solo lugar

            </h2>

            <p class="section-description">

                EMERCRED reúne las herramientas necesarias para

                administrar los principales procesos de crédito.

            </p>

            <div class="benefit-grid">

                <article class="benefit-card">

                    <div class="benefit-icon">&#128100;</div>

                    <h3>Gestión de clientes</h3>

                    <p>

                        Registro, consulta y administración

                        de la información de los clientes.

                    </p>

                </article>

                <article class="benefit-card">

                    <div class="benefit-icon">&#128203;</div>

                    <h3>Solicitudes de crédito</h3>

                    <p>

                        Registro y consulta de solicitudes

                        con sus respectivos estados.

                    </p>

                </article>

                <article class="benefit-card">

                    <div class="benefit-icon">&#128269;</div>

                    <h3>Evaluación crediticia</h3>

                    <p>

                        Revisión de solicitudes, observaciones

                        y decisiones de los analistas.

                    </p>

                </article>

                <article class="benefit-card">

                    <div class="benefit-icon">&#128200;</div>

                    <h3>Historial y seguimiento</h3>

                    <p>

                        Consulta de los movimientos y cambios

                        realizados durante cada proceso.

                    </p>

                </article>

            </div>

        </section>

    </main>

    <!-- FOOTER -->

    <footer class="footer" id="contacto">

        <div class="footer-main">

            <div class="footer-logo">

                <img

                    src="${pageContext.request.contextPath}/assets/img/Logo.png"

                    alt="EMERCRED">

            </div>

            <div class="footer-description">

                EMERCRED es una plataforma integral para la gestión

                de créditos, diseñada para facilitar la administración

                y el seguimiento de los procesos crediticios.

            </div>

            <div class="footer-links">

                <strong>CONTACTO</strong>

                <div class="contact-address">
                    <span>&#128205;</span>
                    <p>
                        Calle 57 #10 - 24<br>
                        Oficina 204<br>
                        Edificio Office 57
                    </p>
                </div>

            </div>

        </div>

        <div class="footer-bottom">

            <span>

                &copy; 2026 EMERCRED. Todos los derechos reservados.

            </span>

            <span>

                Tu aliado en créditos.

            </span>

        </div>

    </footer>

    <script>

        const menuToggle = document.getElementById("menuToggle");

        const navigation = document.getElementById("navigation");

        menuToggle.addEventListener("click", function() {

            navigation.classList.toggle("show");

        });

        document.querySelectorAll(".navigation a").forEach(function(link) {

            link.addEventListener("click", function() {

                navigation.classList.remove("show");

            });

        });

    </script>

</body>

</html>
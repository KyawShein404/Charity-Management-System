<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Congratulations</title>
  <style>
    body {
      font-family: 'Roboto', sans-serif;
      margin: 0;
      padding: 0;
    }

    @keyframes confetti-slow {
      0% { transform: translate3d(0, 0, 0) rotateX(0) rotateY(0); }
      100% { transform: translate3d(25px, 105vh, 0) rotateX(360deg) rotateY(180deg); }
    }

    @keyframes confetti-medium {
      0% { transform: translate3d(0, 0, 0) rotateX(0) rotateY(0); }
      100% { transform: translate3d(100px, 105vh, 0) rotateX(100deg) rotateY(360deg); }
    }

    @keyframes confetti-fast {
      0% { transform: translate3d(0, 0, 0) rotateX(0) rotateY(0); }
      100% { transform: translate3d(-50px, 105vh, 0) rotateX(10deg) rotateY(250deg); }
    }

    .container {
      width: 100vw;
      height: 100vh;
      background: #ffffff;
      border: 1px solid white;
      position: fixed;
      top: 0;
      left: 0;
    }

    .confetti-container {
      perspective: 700px;
      position: absolute;
      overflow: hidden;
      top: 0;
      right: 0;
      bottom: 0;
      left: 0;
    }

    .confetti {
      position: absolute;
      z-index: 1;
      top: -10px;
      border-radius: 0%;
    }

    .confetti--animation-slow {
      animation: confetti-slow 2.25s linear 1 forwards;
    }

    .confetti--animation-medium {
      animation: confetti-medium 1.75s linear 1 forwards;
    }

    .confetti--animation-fast {
      animation: confetti-fast 1.25s linear 1 forwards;
    }

    /* Checkmark */
    .checkmark-circle {
      width: 150px;
      height: 150px;
      position: relative;
      display: inline-block;
      vertical-align: top;
      margin-left: auto;
      margin-right: auto;
    }

    .checkmark-circle .background {
      width: 150px;
      height: 150px;
      border-radius: 50%;
      background: #00C09D;
      position: absolute;
    }

    .checkmark-circle .checkmark {
      border-radius: 5px;
    }

    .checkmark-circle .checkmark.draw:after {
      animation-delay: 100ms;
      animation-duration: 3s;
      animation-timing-function: ease;
      animation-name: checkmark;
      transform: scaleX(-1) rotate(135deg);
      animation-fill-mode: forwards;
    }

    .checkmark-circle .checkmark:after {
      opacity: 1;
      height: 75px;
      width: 37.5px;
      transform-origin: left top;
      border-right: 15px solid white;
      border-top: 15px solid white;
      border-radius: 2.5px !important;
      content: '';
      left: 25px;
      top: 75px;
      position: absolute;
    }

    @keyframes checkmark {
      0% {
        height: 0;
        width: 0;
        opacity: 1;
      }
      20% {
        height: 0;
        width: 37.5px;
        opacity: 1;
      }
      40% {
        height: 75px;
        width: 37.5px;
        opacity: 1;
      }
      100% {
        height: 75px;
        width: 37.5px;
        opacity: 1;
      }
    }

    .submit-btn {
      height: 45px;
      width: 200px;
      font-size: 15px;
      background-color: #00c09d;
      border: 1px solid #00ab8c;
      color: #fff;
      border-radius: 5px;
      box-shadow: 0 2px 4px 0 rgba(87,71,81,.2);
      cursor: pointer;
      transition: all .2s ease-out;
    }

    .submit-btn:hover {
      background-color: #2ca893;
    }

Than Naing Tun, [9/3/2024 10:00 PM]
.hidden {
      display: none;
    }
  </style>
</head>
<body>
<%
    String fname = (String) session.getAttribute("fname");
    String name = request.getParameter("name");
%>

  <div class="js-container container">
    <div class="confetti-container"></div>
    <div class="content" style="text-align:center;margin-top:30px;position:fixed;width:100%;height:100%;top:0px;left:0px;">
      <div class="checkmark-circle">
        <div class="background"></div>
        <div class="checkmark draw"></div>
      </div>
      
      <h1><b>Congratulations <%=fname%>! <br>You are now registered.</b></h1>
      <p><h2>Your contribution make a significant impact on the community.</h2></p>
      <a href="donateform.jsp" class="button" onclick="showConfetti(); showFlowers(); return false;">Return Donte Page</a>
      
    </div>
    <div class="new-content hidden" style="text-align:center;margin-top:30px;position:fixed;width:100%;height:100%;top:0px;left:0px;">
      
    </div>
  </div>

  <script>
    const Confettiful = function(el) {
      this.el = el;
      this.containerEl = null;

      this.confettiFrequency = 3;
      this.confettiColors = ['#EF2964', '#00C09D', '#2D87B0', '#48485E', '#EFFF1D'];
      this.confettiAnimations = ['slow', 'medium', 'fast'];

      this._setupElements();
      this._renderConfetti();
    };

    Confettiful.prototype._setupElements = function() {
      const containerEl = document.createElement('div');
      const elPosition = this.el.style.position;

      if (elPosition !== 'relative' && elPosition !== 'absolute') {
        this.el.style.position = 'relative';
      }

      containerEl.classList.add('confetti-container');
      this.el.appendChild(containerEl);
      this.containerEl = containerEl;
    };

    Confettiful.prototype._renderConfetti = function() {
      this.confettiInterval = setInterval(() => {
        const confettiEl = document.createElement('div');
        const confettiSize = (Math.floor(Math.random() * 8) + 20) + 'px';
        const confettiBackground = this.confettiColors[Math.floor(Math.random() * this.confettiColors.length)];
        const confettiLeft = (Math.floor(Math.random() * this.el.offsetWidth)) + 'px';
        const confettiAnimation = this.confettiAnimations[Math.floor(Math.random() * this.confettiAnimations.length)];

        confettiEl.classList.add('confetti', 'confetti--animation-' + confettiAnimation);
        confettiEl.style.left = confettiLeft;
        confettiEl.style.width = confettiSize;
        confettiEl.style.height = confettiSize;
        confettiEl.style.backgroundColor = confettiBackground;

        confettiEl.removeTimeout = setTimeout(() => {
          confettiEl.parentNode.removeChild(confettiEl);
        }, 3000);

        this.containerEl.appendChild(confettiEl);
      }, 25);
    };

    window.addEventListener('load', () => {
      new Confettiful(document.querySelector('.js-container'));
    });

    function handleContinue() {
      document.querySelector('.content').classList.add('hidden');
      document.querySelector('.new-content').classList.remove('hidden');
    }
  </script>
</body>
</html>
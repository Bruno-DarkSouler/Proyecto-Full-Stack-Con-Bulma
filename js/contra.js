const contrasena = document.getElementById("entrada_contrasena");
const alerta_vacio = document.getElementById("alerta_vacio");
const alerta_numero = document.getElementById("alerta_numero");
const alerta_caracteres = document.getElementById("alerta_caracteres");
const boton_enviar = document.getElementById("boton_enviar");
let enviar = false;
ocultarAlertas();


contrasena.onkeyup = () => {
    ocultarAlertas();
    if(contrasena.value.length < 8){
        alerta_caracteres.style.display = "block";
        contrasena.classList.add("is-danger");
        enviar = false;
    }
    if(esNumero(contrasena.value)){
        alerta_numero.style.display = "block";
        contrasena.classList.add("is-danger");
        enviar = false;
    }
    if(contrasena.value == ""){
        alerta_vacio.style.display = "block";
        contrasena.classList.add("is-danger");
        enviar = false;
    }
}

function esNumero(texto){
    for(let i = 0; i < 10; i++){
        if(texto.includes(String(i))){
            return false;
        }
    }
    return true;
}

function ocultarAlertas(){
    alerta_caracteres.style.display = "none";
    alerta_numero.style.display = "none";
    alerta_vacio.style.display = "none";
    contrasena.classList.remove("is-danger");
    enviar = true;
}

boton_enviar.onclick = () => {
    if(enviar){
        try{
            const ajax = new XMLHttpRequest();
            let datos_envio = {contra: contrasena.value};
    
            ajax.open("POST", "../php/envio_contra.php");
            ajax.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
            ajax.send(JSON.stringify(datos_envio));

            ajax.onload = () => {
                alert(ajax.responseText);
            }

        } catch(error){
            console.error("Error en ", error)
        }
    }
}





let boton_reporte = document.getElementById("boton_reporte");

boton_reporte.onclick = () => {
    const consulta = new XMLHttpRequest();

    consulta.open("POST", "./php/reporte_previo.php");
    consulta.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
    consulta.send(localStorage.getItem("registros"));

    consulta.onload = () => {
        console.log("JAJAJAJAJAJJAJAJAAJJ    " + consulta.responseText);
        window.location = "./php/generar_reporte.php";
    }
}
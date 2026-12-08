function operacije() {
var broj1 = new Number(document.Forma.Sabirak1.value);
var broj2 = new Number(document.Forma.Sabirak2.value);
var zbir = new Number();
var razlika = new Number();
var proizvod = new Number();
var kolicnik = new Number();
zbir = broj1 + broj2;
razlika = broj1 - broj2;
proizvod = broj1 * broj2;
kolicnik = broj1 / broj2;

let brojOperacija = 0;
if (document.Forma.Sabiranje.checked) brojOperacija++;
if (document.Forma.Oduzimanje.checked) brojOperacija++;
if (document.Forma.Mnozenje.checked) brojOperacija++;
if (document.Forma.Dijeljenje.checked) brojOperacija++

if (brojOperacija === 0) {
alert("Molimo vas da izaberete operaciju.");
} else if (brojOperacija > 1) {
alert("Molimo vas da izaberete samo jednu operaciju.");
}
else if (brojOperacija === 1) {
if (document.Forma.Sabiranje.checked == true) {
alert("Zbir dva broja " + broj1 + " i " + broj2 + " jeste broj " + zbir);
console.log("zbir");
}
else if (document.Forma.Oduzimanje.checked == true) {

alert(`Razlika dva broja ${broj1} i ${broj2} jeste broj ${razlika}`);
} 
else if (document.Forma.Mnozenje.checked == true) {
alert("Proizvod dva broja " + broj1 + " i " + broj2 + " jeste broj " + proizvod);
}

else if (document.Forma.Dijeljenje.checked == true) {
    alert("Količnik dva broja " + broj1 + " i " + broj2 + " jeste broj " + kolicnik);

    }
  }
}
let brojOperacija = 0;
if (document.Forma.Sabiranje.checked) brojOperacija++;
if (document.Forma.Oduzimanje.checked) brojOperacija++;
if (document.Forma.Mnozenje.checked) brojOperacija++;
if (document.Forma.Dijeljenje.checked) brojOperacija++;

if (brojOperacija === 0) {
alert("Molimo vas da izaberete operaciju.");
} else if (brojOperacija > 1) {
alert("Molimo vas da izaberete samo jednu operaciju.");
}
else if (brojOperacija === 1) {
if (document.Forma.Sabiranje.checked == true) {
alert("Zbir dva broja " + broj1 + " i " + broj2 + " jeste broj " + zbir);
console.log("zbir");
}
else if (document.Forma.Oduzimanje.checked == true) {

alert(`Razlika dva broja ${broj1} i ${broj2} jeste broj ${razlika}`);
} else if (document.Forma.Mnozenje.checked == true) {
alert("Proizvod dva broja " + broj1 + " i " + broj2 + " jeste broj " + proizvod);
} else if (document.Forma.Dijeljenje.checked == true) {
alert("Količnik dva broja " + broj1 + " i " + broj2 + " jeste broj " + kolicnik);
}
}
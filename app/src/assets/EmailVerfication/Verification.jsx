import { useState } from "react";
import { FaTimes } from "react-icons/fa";        // Font Awesome
import { IoClose } from "react-icons/io5";       // Ionicons
import { MdClose } from "react-icons/md";        // Material Icons
import { RxCross2 } from "react-icons/rx";       // Radix Icons


export const Verification = () => {
 const[txt,settxt]=useState("");
 const[error,seterror]=useState("");
 
    function Handleerror(){
      var  para  =   document.querySelector(".error")
      var styeinput = document.querySelector(".input")
        if(txt == ""){
            seterror("Please enter email...")
            para.style.color = "#47525A"
            styeinput.style.borderColor = "47525A"
            
        }
        else if(txt.includes("#")|| (txt.includes("!"))||(txt.includes("$"))||(txt.includes("%"))||(txt.includes("^"))||(txt.includes("&"))||(txt.includes("*"))||(txt.includes("("))||(txt.includes(")"))||(txt.includes("["))||(txt.includes("]"))||(txt.includes("/"))||(txt.includes("|"))||(txt.includes(";"))||(txt.includes(","))||(txt.includes("?"))){
            seterror("Please enter valid email!")
            para.style.color = "red"
             styeinput.style.borderColor = "red"
        }
        else if(txt.length>= 20  && txt.endsWith(".com") && txt == txt.toLowerCase() || txt.endsWith("ac.in")){
           seterror("Sucessfully Subscribed!")
           para.style.color = "green"
            styeinput.style.borderColor = "green"
        }   
        else{
            seterror("Please enter valid email!")
            para.style.color = "red"
             styeinput.style.borderColor = "red"
        }
       
    }
   
  return (
<>
<div className="card">
    <div className="popup">
        <MdClose size={25} color="black" className="crossicon" />
        <h1 className='heading'>Subscribe to our Newsletter</h1>
        <p className='paragraph'>Stay updated with our latest news and special offers</p>
        <form action="">
        <input type="email" placeholder='Enter your email' onChange={(e)=>settxt(e.target.value)} className="input" /><br />
       </form>
     <p className="error">{error}</p>
        <button onClick={Handleerror}>Subsribe</button>
    </div>
    </div>
    </>
  )
}

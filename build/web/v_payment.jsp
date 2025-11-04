<%-- 
    Document   : v_payment
    Created on : Apr 29, 2023, 8:41:16 AM
    Author     : ajit
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
        <script src="//maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
        <script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
    </head>
     
    <body>

        <div class="col-md-6 offset-md-3">
            <span class="anchor" id="formPayment"></span>
            <hr class="my-5">

            <!-- form card cc payment -->
            <div class="card card-outline-secondary">
                <div class="card-body">
                    <h3 class="text-center">Credit Card Payment</h3>
                    <hr>
                    <div class="alert alert-info p-2 pb-3">
                        <a class="close font-weight-normal initialism" data-dismiss="alert" href="#"><samp>×</samp></a> 
                        CVC code is required.
                    </div>
                    <form class="form" role="form"action="v_payment" method="POST" autocomplete="off">
                        <div class="form-group">
                            <label for="cc_name">Card Holder's Name</label>
                            <input type="text" class="form-control" id="cc_name" pattern="\w+ \w+.*" title="First and last name" required="required">
                        </div>
                        <div class="form-group">
                            <label>Card Number</label>
                            <input type="text" class="form-control" autocomplete="off" maxlength="20" pattern="\d{16}" title="Credit card number" required="">
                        </div>
                        <div class="form-group row">
                            <label class="col-md-12">Card Exp. Date</label>
                            <div class="col-md-4">
                                <select class="form-control" name="cc_exp_mo" size="0">
                                    <option value="01">01</option>
                                    <option value="02">02</option>
                                    <option value="03">03</option>
                                    <option value="04">04</option>
                                    <option value="05">05</option>
                                    <option value="06">06</option>
                                    <option value="07">07</option>
                                    <option value="08">08</option>
                                    <option value="09">09</option>
                                    <option value="10">10</option>
                                    <option value="11">11</option>
                                    <option value="12">12</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <select class="form-control" name="cc_exp_yr" size="0">
                                    <option>2014</option>
                                    <option>2015</option>
                                    <option>2016</option>
                                    <option>2017</option>
                                    <option>2018</option>
                                    <option>2019</option>
                                    <option>2020</option>
                                    <option>2021</option>
                                    <option>2022</option>
                                    <option>2023</option>

                                </select>
                            </div>
                            <div class="col-md-4">
                                <input type="text" class="form-control" autocomplete="off" maxlength="3" pattern="\d{3}" title="Three digits at back of your card" required="" placeholder="CVC">
                            </div>
                        </div>
                        <div class="row">
                            <label class="col-md-12">Amount</label>
                        </div>

                        

                        <div class="form-inline">
                            <div class="input-group">
                                <div class="input-group-prepend"><span class="input-group-text">$</span></div>
                                <input type="text" class="form-control text-right" id="exampleInputAmount"  value="<%=session.getAttribute("txt_Price")%>"placeholder="39">
                                <div class="input-group-append"><span class="input-group-text">.00</span></div>
                            </div>
                        </div>
                      

                        <hr>
                        <input type="date" hidden="" name="startdate"id="currentDateInput">
                         <input type="date" hidden="" name="enddate" id="futureDateInput" >

                        <div class="form-group row">
                            <div class="col-md-6">
                                <!--<button type="reset" class="btn btn-default btn-lg btn-block">Cancel</button>-->
                                <a  onclick="history.back()" value="Back"class="btn btn-success btn-lg btn-block" href="V_Nominiee.jsp" role="button"><h5 style="color: white">Back</h5></a>

                            </div>
                            <div class="col-md-6">
                                <button type="submit" name="btn1" class="btn btn-success btn-lg btn-block" value="Submit" onclick="preventBack()">Submit</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            <!-- /form card cc payment -->


     <script>
  function preventBack(){window.history.forward();}
  setTimeout("preventBack()", 0);
  window.onunload=function(){null};
</script>
       
<script>
    window.onload = function() {
      // Get the current date
      var currentDate = new Date();

      // Add 365 days to the current date
      var futureDate = new Date();
      futureDate.setDate(currentDate.getDate() + 365);

      // Set the value of the input tags
      document.getElementById("currentDateInput").valueAsDate = currentDate;
      document.getElementById("futureDateInput").valueAsDate = futureDate;
    }
  </script>

    </body>
</html>

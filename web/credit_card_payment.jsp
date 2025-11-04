<%-- 
    Document   : credit_card_payment
    Created on : Apr 21, 2023, 9:17:44 PM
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
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js">

    </script>
    </head>
     
    <body>

        <div class="col-md-6 offset-md-3" style="margin-top: 30px">
            <span class="anchor" id="formPayment"></span>
            <!--<hr class="my-5">-->

            <!-- form card cc payment -->
            <div class="card card-outline-secondary">
                <div class="card-body">
                    <h3 class="text-center">Credit Card Payment</h3>
                    <hr>
                    <div class="alert alert-info p-2 pb-3">
                        <a class="close font-weight-normal initialism" data-dismiss="alert" href="#"><samp>×</samp></a> 
                        CVV code is required.
                    </div>
                    <form class="form" role="form"action="credit_card_payment" method="POST" autocomplete="off">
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
                                    <option>2024</option>
                                    <option>2025</option>
                                    <option>2026</option>
                                    <option>2027</option>

                                    <option>2028</option>
                                    <option>2029</option>
                                    <option>2030</option>
                                    <option>2031</option>
                                    <option>2032</option>
                                    <option>2033</option>
                                    <option>2034</option>
                                    <option>2035</option>
                                    <option>2036</option>
                                    <option>2037</option>

                                    <option>2038</option>
                                    <option>2039</option>
                                    <option>2030</option>
                                    <option>2041</option>
                                    <option>2042</option>
                                    <option>2043</option>
                                    <option>2044</option>
                                    <option>2045</option>
                                    <option>2046</option>
                                    <option>2047</option>

                                    <option>2048</option>
                                    <option>2049</option>
                                    <option>2050</option>
                                    <option>2051</option>
                                    <option>2052</option>
                                    <option>2053</option>

                                </select>
                            </div>
                            <div class="col-md-4">
                                <input type="text" class="form-control" autocomplete="off" maxlength="3" pattern="\d{3}" title="Three digits at back of your card" required="" placeholder="CVV">
                            </div>
                        </div>
                        <div class="row">
                            <label class="col-md-12">Amount</label>
                        </div>

                        

                        <div class="form-inline">
                            <div class="input-group">
                                <div class="input-group-prepend"><span class="input-group-text">Rs</span></div>
                                <input type="text" class="form-control text-right" id="exampleInputAmount"  value="<%=session.getAttribute("buyprice")%>"placeholder="39">
                                <div class="input-group-append"><span class="input-group-text">.00</span></div>
                            </div>
                        </div>
                      

                        <hr>
                        <input type="date" hidden=""  name="startdate"id="currentDateInput">
                        <input type="date" hidden="" name="enddate" id="futureDateInput" >
            <br>
                        <div class="form-group row">
                            <div class="col-md-6">
                                <!--<button type="reset" class="btn btn-default btn-lg btn-block">Cancel</button>-->
                                <a  onclick="history.back()" value="Back"class="btn btn-success btn-lg btn-block" href="Health_Nominiee.jsp" role="button"><h5 style="color: white">Back</h5></a>

                            </div>
                            <div class="col-md-6">
                                <button type="submit" name="btn1" class="btn btn-success btn-lg btn-block" value="Submit" onclick="preventBack()">Submit</button>
                            </div>
                        </div>
                    </form>
                </div>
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

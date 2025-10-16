package com.src.seltesting;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;

public class SelPatientTesting {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		ChromeDriver driver = new ChromeDriver();
		driver.manage().window().maximize();
		driver.get("http://localhost:8080/Hospital-16");
		driver.findElement(By.xpath("/html/body/div/a[1]")).click();
		
		WebElement uname = driver.findElement(By.name("username"));
		uname.sendKeys("varsha");
		WebElement pass = driver.findElement(By.name("password"));
		pass.sendKeys("v");
		driver.findElement(By.xpath("/html/body/div/form[1]/button")).click();
		
		//book appointment
		driver.findElement(By.xpath("/html/body/div[1]/a[1]")).click();
		driver.findElement(By.xpath("/html/body/div/div/form/select")).click();
		driver.findElement(By.xpath("/html/body/div/div[1]/form/select/option[10]")).click();
		
		 WebElement dateInput = driver.findElement(By.name("date"));
         dateInput.sendKeys("18-10-2025");
         driver.findElement(By.xpath("/html/body/div/div[2]/form/input[3]")).click();
        
         driver.findElement(By.xpath("/html/body/div/div[3]/form/select[1]")).click();
         driver.findElement(By.xpath("/html/body/div/div[3]/form/select[1]/option[2]")).click();
         
        uname = driver.findElement(By.name("name"));
 		uname.sendKeys("varsha");
 		WebElement email = driver.findElement(By.name("email"));
		email.sendKeys("varsha@gmail.com");
		WebElement phone = driver.findElement(By.name("phone"));
		phone.sendKeys("8901234567");
		driver.findElement(By.xpath("/html/body/div/div[3]/form/select[2]")).click();
		driver.findElement(By.xpath("/html/body/div/div[3]/form/select[2]/option[3]")).click();
		driver.findElement(By.xpath("/html/body/div/div[3]/form/input[6]")).click();
		
		// view appointments
		driver.findElement(By.xpath("/html/body/div[1]/a[2]")).click();
		driver.findElement(By.xpath("//a[@href='/Hospital-16/CancelAppointmentServlet?id=166']")).click();
		
		driver.findElement(By.xpath("/html/body/nav/a[1]")).click();
		
		//view previous elements
		driver.findElement(By.xpath("/html/body/div[1]/a[3]")).click();
				
		//logout
		driver.findElement(By.xpath("/html/body/nav/a[4]")).click();	

	}

}

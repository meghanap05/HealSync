package com.src.annotations;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.FIELD)

public @interface NewColumn {

	String name();
    boolean primaryKey() default false;
    boolean nullable() default true;
    int length() default 255;
	
}

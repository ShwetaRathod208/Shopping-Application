package com.spa.dto;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.SequenceGenerator;

import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
public class Product {

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY,generator="proid_generator")
	@SequenceGenerator(name="proid_generator",initialValue=5001,allocationSize=1)
	private int pid;
	private String pname;
	private double pprice;
	private String pbrand;
}

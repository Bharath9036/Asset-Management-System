package com.boot.assetmanagement.dto;

import java.time.LocalDate;

import com.boot.assetmanagement.enums.AssetCategory;
import com.boot.assetmanagement.enums.AssetStatus;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class AssetRequest {

    private String assetCode;
    private String name;
    private AssetCategory category;
    private String brand;
    private String model;
    private LocalDate purchaseDate;
    private AssetStatus status;
    private String companyName;
}

package controller;

/**
 * MultipartConfig
 */
public @interface MultipartConfig {

    int fileSizeThreshold();

    int maxFileSize();

}

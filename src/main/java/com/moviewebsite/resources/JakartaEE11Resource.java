package com.moviewebsite.resources;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;

// Provides a test endpoint for Jakarta RESTful Web Services.
@Path("jakartaee11")
public class JakartaEE11Resource {

    // Returns a response to verify that the REST service is working.
    @GET
    public Response ping(){
        return Response
                .ok("ping Jakarta EE")
                .build();
    }
}
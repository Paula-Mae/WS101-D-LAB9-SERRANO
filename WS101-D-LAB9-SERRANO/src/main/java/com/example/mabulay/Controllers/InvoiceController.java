package com.example.mabulay.Controllers;

import com.example.mabulay.Entities.Invoice;
import com.example.mabulay.Services.InvoiceService;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/invoices")
public class InvoiceController {

    private final InvoiceService invoiceService;

    public InvoiceController(InvoiceService invoiceService) {
        this.invoiceService = invoiceService;
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Invoice createInvoice(
            @RequestParam long customerId,
            @RequestBody List<Long> productIds) {
        return invoiceService.createInvoice(customerId, productIds);
    }

    @GetMapping
    public List<Invoice> getInvoices() {
        return invoiceService.getAllInvoices();
    }
}

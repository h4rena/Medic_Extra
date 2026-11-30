package main.java.medic.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import org.hibernate.annotations.ColumnDefault;
import org.hibernate.annotations.Generated;

@Entity
@Table(name = "patient")
public class Patient {

    @Id
    @Generated
    @ColumnDefault("'PAT' || LPAD(nextval('patient_id_seq')::text, 4, '0')")
    @Column(name = "id_patient")
    private String id_patient;

    @Column(name = "nom")
    private String nom;

    @Column(name = "prenom")
    private String prenom;

    @Column(name = "contact")
    private String contact;

    @Column(name = "email")
    private String email;

    public Patient() {
    }

    public Patient(String id_patient, String nom, String prenom) {
        this.id_patient = id_patient;
        this.nom = nom;
        this.prenom = prenom;
    }

    public Patient(String id_patient, String nom, String prenom, String contact, String email) {
        this.id_patient = id_patient;
        this.nom = nom;
        this.prenom = prenom;
        this.contact = contact;
        this.email = email;
    }

    public String getId_patient() {
        return id_patient;
    }

    public void setId_patient(String id_patient) {
        this.id_patient = id_patient;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    @Override
    public String toString() {
        return "Patient{id_patient='" + id_patient + "', nom='" + nom + "', prenom='" + prenom
                + "', contact='" + contact + "', email='" + email + "'}";
    }
}

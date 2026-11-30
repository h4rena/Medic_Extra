package main.java.medic.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import org.hibernate.annotations.ColumnDefault;
import org.hibernate.annotations.Generated;

@Entity
@Table(name = "medecin")
public class Medecin {

    @Id
    @Generated
    @ColumnDefault("'MED' || LPAD(nextval('medecin_id_seq')::text, 4, '0')")
    @Column(name = "id_medecin")
    private String id_medecin;

    @Column(name = "nom")
    private String nom;

    @Column(name = "prenom")
    private String prenom;

    @Column(name = "contact")
    private String contact;

    @Column(name = "email")
    private String email;

    public Medecin() {
    }

    public Medecin(String id_medecin, String nom, String prenom) {
        this.id_medecin = id_medecin;
        this.nom = nom;
        this.prenom = prenom;
    }

    public Medecin(String id_medecin, String nom, String prenom, String contact, String email) {
        this.id_medecin = id_medecin;
        this.nom = nom;
        this.prenom = prenom;
        this.contact = contact;
        this.email = email;
    }

    public String getId_medecin() {
        return id_medecin;
    }

    public void setId_medecin(String id_medecin) {
        this.id_medecin = id_medecin;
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
        return "Medecin{id_medecin='" + id_medecin + "', nom='" + nom + "', prenom='" + prenom
                + "', contact='" + contact + "', email='" + email + "'}";
    }
}

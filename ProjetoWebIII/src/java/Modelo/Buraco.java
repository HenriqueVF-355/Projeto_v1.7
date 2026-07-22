/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author QI
 */
public class Buraco {
    private Integer id;
    private String rua;
    private String bairro;
    private String data;
    private String pontoReferencia;
    private String observacao;
    private Integer idusuario;

    public Buraco(Integer id, String rua, String bairro, String data, String pontoReferencia, String observacao, Integer idusuario) {
        this.id = id;
        this.rua = rua;
        this.bairro = bairro;
        this.data = data;
        this.pontoReferencia = pontoReferencia;
        this.observacao = observacao;
        this.idusuario = idusuario;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getRua() {
        return rua;
    }

    public void setRua(String rua) {
        this.rua = rua;
    }

    public String getBairro() {
        return bairro;
    }

    public void setBairro(String bairro) {
        this.bairro = bairro;
    }

    public String getData() {
        return data;
    }

    public void setData(String data) {
        this.data = data;
    }

    public String getPontoReferencia() {
        return pontoReferencia;
    }

    public void setPontoReferencia(String pontoReferencia) {
        this.pontoReferencia = pontoReferencia;
    }

    public String getObservacao() {
        return observacao;
    }

    public void setObservacao(String observacao) {
        this.observacao = observacao;
    }
    
    public Integer getIdusuario(){
        return idusuario;
    }
    
    public void setIdusuario(Integer idusuario){
        this.idusuario = idusuario;
    }

    @Override
    public String toString() {
        return id + rua + bairro + data + pontoReferencia + observacao + idusuario;
    }
    
    
}
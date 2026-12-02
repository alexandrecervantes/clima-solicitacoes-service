package br.edu.ucsal.clima.solicitacoes;
import java.util.Map; import org.springframework.beans.factory.annotation.Value; import org.springframework.http.HttpHeaders; import org.springframework.stereotype.Component; import org.springframework.web.client.RestClient;
@Component public class ReservaClient { private final RestClient client; public ReservaClient(@Value("${app.reservas.base-url}") String url){client=RestClient.builder().baseUrl(url).build();}
 public void liberar(String reservaId,String token){client.patch().uri("/api/v1/reservas/{id}/liberar",reservaId).header(HttpHeaders.AUTHORIZATION,token).body(Map.of()).retrieve().toBodilessEntity();}
 public String solicitar(Map<String,Object> pedido,String token){try{var result=client.post().uri("/api/v1/reservas/solicitacoes").header(HttpHeaders.AUTHORIZATION,token).body(pedido).retrieve().body(Map.class);return result==null?null:String.valueOf(result.get("id"));}catch(Exception e){throw new IllegalStateException("Solicitação aprovada, mas não foi possível coordenar a reserva. Verifique o serviço de Reservas e tente novamente.",e);}}
}

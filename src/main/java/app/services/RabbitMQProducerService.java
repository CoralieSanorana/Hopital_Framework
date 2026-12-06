package app.services;

import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;
import com.rabbitmq.client.MessageProperties;

import java.nio.charset.StandardCharsets;

public class RabbitMQProducerService {

    private static final String HOST = "localhost";
    private static final int PORT = 5672; // Port AMQP de RabbitMQ
    private static final String USERNAME = "guest";
    private static final String PASSWORD = "guest";
    
    // L'instance (Virtual Host) et la Queue choisies
    private static final String VIRTUAL_HOST = "hopital_instance";
    private static final String QUEUE_NAME = "patient_qrcode_queue";

    public void envoyerMessageCreationPatient(int patientId) {
        ConnectionFactory factory = new ConnectionFactory();
        factory.setHost(HOST);
        factory.setPort(PORT);
        factory.setUsername(USERNAME);
        factory.setPassword(PASSWORD);
        factory.setVirtualHost(VIRTUAL_HOST);

        // Le try-with-resources ferme automatiquement le channel et la connexion
        try (Connection connection = factory.newConnection();
             Channel channel = connection.createChannel()) {

            // S'assure que la queue existe (durable = true)
            channel.queueDeclare(QUEUE_NAME, true, false, false, null);

            // Format exact demandé dans vos notes
            String message = "Patient id: " + patientId + " est cree";

            // Envoi du message persistant dans la queue
            channel.basicPublish(
                "", 
                QUEUE_NAME, 
                MessageProperties.PERSISTENT_TEXT_PLAIN, 
                message.getBytes(StandardCharsets.UTF_8)
            );

            System.out.println("[Producteur] Message envoye : '" + message + "'");

        } catch (Exception e) {
            System.err.println("[Producteur] Erreur lors de l'envoi RabbitMQ : " + e.getMessage());
            e.printStackTrace();
        }
    }
}

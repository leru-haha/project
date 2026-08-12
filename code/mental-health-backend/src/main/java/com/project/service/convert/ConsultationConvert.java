package com.project.service.convert;

import com.project.entity.ConsultationMessage;
import com.project.entity.ConsultationSession;
import com.project.entity.dto.response.ConsultationMessageResponseDTO;
import com.project.entity.dto.response.ConsultationSessionResponseDTO;
import org.springframework.stereotype.Component;

/**
 * 咨询模块对象转换器
 *
 * @author system
 */
@Component
public class ConsultationConvert {

    /**
     * 转换会话实体为响应DTO
     */
    public ConsultationSessionResponseDTO toResponseDTO(ConsultationSession session) {
        if (session == null) {
            return null;
        }

        ConsultationSessionResponseDTO responseDTO = new ConsultationSessionResponseDTO();
        responseDTO.setId(session.getId());
        responseDTO.setUserId(session.getUserId());
        responseDTO.setSessionTitle(session.getSessionTitle());
        responseDTO.setStartedAt(session.getStartedAt());

        return responseDTO;
    }

    /**
     * 转换消息实体为响应DTO
     */
    public ConsultationMessageResponseDTO toMessageResponseDTO(ConsultationMessage message) {
        if (message == null) {
            return null;
        }

        ConsultationMessageResponseDTO responseDTO = new ConsultationMessageResponseDTO();
        responseDTO.setId(message.getId());
        responseDTO.setSessionId(message.getSessionId());
        responseDTO.setSenderType(message.getSenderType());
        responseDTO.setMessageType(message.getMessageType());
        responseDTO.setContent(message.getContent());
        responseDTO.setEmotionTag(message.getEmotionTag());
        responseDTO.setAiModel(message.getAiModel());
        responseDTO.setCreatedAt(message.getCreatedAt());

        return responseDTO;
    }
}

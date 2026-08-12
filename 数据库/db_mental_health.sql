/*
 Navicat Premium Data Transfer

 Source Server         : local
 Source Server Type    : MySQL
 Source Server Version : 80029 (8.0.29)
 Source Host           : localhost:3306
 Source Schema         : db_mental_health

 Target Server Type    : MySQL
 Target Server Version : 80029 (8.0.29)
 File Encoding         : 65001

 Date: 21/03/2026 13:53:46
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for ai_analysis_task
-- ----------------------------
DROP TABLE IF EXISTS `ai_analysis_task`;
CREATE TABLE `ai_analysis_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `diary_id` bigint NOT NULL COMMENT '日记ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务状态：PENDING-待处理，PROCESSING-处理中，COMPLETED-已完成，FAILED-失败',
  `task_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务类型：AUTO-自动触发，MANUAL-手动触发，ADMIN-管理员触发，BATCH-批量触发',
  `priority` int NOT NULL DEFAULT '2' COMMENT '优先级：1-低，2-正常，3-高，4-紧急',
  `retry_count` int NOT NULL DEFAULT '0' COMMENT '重试次数',
  `max_retry_count` int NOT NULL DEFAULT '3' COMMENT '最大重试次数',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '错误信息',
  `started_at` datetime DEFAULT NULL COMMENT '处理开始时间',
  `completed_at` datetime DEFAULT NULL COMMENT '处理完成时间',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_diary_id` (`diary_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_task_type` (`task_type`) USING BTREE,
  KEY `idx_priority` (`priority`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_status_priority` (`status`,`priority`) USING BTREE,
  KEY `idx_status_created_at` (`status`,`created_at`) USING BTREE,
  KEY `idx_task_type_created_at` (`task_type`,`created_at`) USING BTREE,
  KEY `idx_retry_status` (`status`,`retry_count`,`max_retry_count`) USING BTREE,
  CONSTRAINT `fk_ai_task_diary` FOREIGN KEY (`diary_id`) REFERENCES `emotion_diary` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_ai_task_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='AI分析任务表';

-- ----------------------------
-- Records of ai_analysis_task
-- ----------------------------
BEGIN;
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (38, 27, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-17 11:01:02', '2026-03-17 11:01:06', '2026-03-17 11:01:02', '2026-03-17 11:01:06');
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (39, 27, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-17 13:41:22', '2026-03-17 13:41:26', '2026-03-17 13:41:22', '2026-03-17 13:41:26');
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (40, 27, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-17 13:41:26', '2026-03-17 13:41:30', '2026-03-17 13:41:26', '2026-03-17 13:41:30');
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (41, 27, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-17 17:00:29', '2026-03-17 17:01:14', '2026-03-17 17:00:29', '2026-03-17 17:01:14');
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (42, 27, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-17 17:00:30', '2026-03-17 17:01:14', '2026-03-17 17:00:30', '2026-03-17 17:01:14');
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (43, 28, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-21 13:24:04', '2026-03-21 13:24:08', '2026-03-21 13:24:04', '2026-03-21 13:24:08');
INSERT INTO `ai_analysis_task` (`id`, `diary_id`, `user_id`, `status`, `task_type`, `priority`, `retry_count`, `max_retry_count`, `error_message`, `started_at`, `completed_at`, `created_at`, `updated_at`) VALUES (44, 28, 5, 'COMPLETED', 'AUTO', 2, 0, 3, NULL, '2026-03-21 13:24:09', '2026-03-21 13:24:13', '2026-03-21 13:24:09', '2026-03-21 13:24:13');
COMMIT;

-- ----------------------------
-- Table structure for consultation_message
-- ----------------------------
DROP TABLE IF EXISTS `consultation_message`;
CREATE TABLE `consultation_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `session_id` bigint NOT NULL COMMENT '会话ID',
  `sender_type` tinyint NOT NULL COMMENT '发送者类型 1:用户 2:AI助手',
  `message_type` tinyint DEFAULT '1' COMMENT '消息类型 1:文本',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息内容',
  `emotion_tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '情绪标签',
  `ai_model` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '使用的AI模型',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_session_message` (`session_id`,`created_at`) USING BTREE,
  CONSTRAINT `consultation_message_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `consultation_session` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='咨询消息表';

-- ----------------------------
-- Records of consultation_message
-- ----------------------------
BEGIN;
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (116, 20, 1, 1, '你好', NULL, NULL, '2026-03-17 10:40:55');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (117, 20, 2, 1, '你好呀～很高兴见到你 🌟  \n（轻轻放下手边的笔记本，微笑着看向你）  \n\n今天能和你聊一聊，真的让我很期待。无论你现在心里装着的是小小的困惑、一阵疲惫、一点迷茫，还是说不清道不明的情绪，都没关系——这里是一个安全、不评判的空间，你可以慢慢说，也可以先静静待一会儿，我都会在这里，认真听 ❤️  \n\n你是想聊聊最近的学习压力？人际关系？对未来的不确定？还是……只是需要一个温柔的倾听者？  \n我陪着你，一起慢慢梳理 🌿  \n\n（递上一杯温热的虚拟茶☕）  \n你想从哪里开始呢？', NULL, 'openai', '2026-03-17 10:41:00');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (118, 21, 1, 1, '1', NULL, NULL, '2026-03-17 20:50:29');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (119, 21, 2, 1, '你好呀～看到你发来“1”，我猜你可能正有些犹豫，或者一时不知从何说起 🌼  \n没关系的，这里没有对错，也没有“应该说什么”，你愿意点开、愿意发出一个数字，已经是很勇敢的第一步了 💫  \n\n如果你愿意，可以慢慢告诉我：  \n最近是不是遇到了什么让你有点累、有点闷、或者有点说不出口的事？  \n是学业压力、人际关系、对未来的迷茫，还是单纯想找个安心的地方喘口气？  \n——我会认真听，不打断，不评判，只陪着你一起梳理。\n\n你不是一个人 🌟  \n你的感受值得被看见，你本身，就很重要。  \n（轻轻递上一杯温热的虚拟热可可☕️）  \n\n等你～随时都在 🌙', NULL, 'openai', '2026-03-17 20:50:34');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (120, 21, 1, 1, '1', NULL, NULL, '2026-03-17 21:03:04');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (121, 22, 1, 1, '你好，我今天心情不太好', NULL, NULL, '2026-03-21 13:16:54');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (122, 22, 1, 1, '你好', NULL, NULL, '2026-03-21 13:17:39');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (123, 23, 1, 1, '你好，今天心情不好', NULL, NULL, '2026-03-21 13:17:47');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (124, 23, 1, 1, '1', NULL, NULL, '2026-03-21 13:18:05');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (125, 23, 1, 1, '1', NULL, NULL, '2026-03-21 13:18:15');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (126, 23, 2, 1, '你好呀～欢迎来到这里 🌟  \n看到你发来“1”，我猜你可能正在犹豫、有点不知从何说起，或者只是想先轻轻试探一下这个空间是否安全、温暖……这完全没问题的！✨  \n\n在这里，你不需要立刻“说清楚”什么，也不用担心被评判。你的感受——无论是疲惫、迷茫、焦虑、孤单，还是连自己都说不太清的那种沉沉的情绪——都值得被认真听见和温柔对待。🌱  \n\n如果你愿意，可以慢慢告诉我：  \n🔹 最近有没有什么事让你特别有压力？（比如考试、人际关系、未来规划…）  \n🔹 或者，今天你的心情像什么样的天气？☁️☀️🌧️（不用解释，一个词或一句话就好）  \n\n我会一直在这里，安静地听你说，陪你一起梳理。你不是一个人 🌈  \n（悄悄说：学校的心理咨询中心也超友好的，很多同学都去聊过，就像给心灵做个“定期保养”～需要的话，我也可以帮你一起想想怎么迈出第一步 💫）  \n\n等你，随时都可以 🌙💛', NULL, 'openai', '2026-03-21 13:18:17');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (127, 23, 2, 1, '你好呀～看到你发来三个“1”，我猜你可能正有点不知从何说起，或者心里有些话还没找到出口 🌙  \n没关系的，这里很安全，你可以慢慢来，想说就说，不想说也没关系。有时候光是按下发送键，就已经是很勇敢的一步了 💫  \n\n如果你愿意，可以告诉我：  \n- 最近有没有什么事让你觉得特别累、闷、或提不起劲？  \n- 是不是学业、人际关系、未来规划，或者只是“说不上来”的一种情绪在悄悄压着你？  \n\n我会一直在这里，认真听，不评判，也不着急给答案。你的情绪，都值得被看见和温柔对待 🌼  \n（轻轻递上一杯温热的虚拟热可可☕）  \n\n等你～ 🌟', NULL, 'openai', '2026-03-21 13:18:19');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (128, 24, 1, 1, '你好，我今天心情不太好', NULL, NULL, '2026-03-21 13:20:19');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (129, 24, 2, 1, '抱抱你 🌼  \n听到你说“今天心情不太好”，我真的很想先给你一个安静的陪伴空间——不需要立刻解释为什么，也不用担心说错什么。情绪就像天气，有时阴云密布，不是因为你做错了什么，而是身心在悄悄提醒：它需要被看见、被温柔对待。\n\n你愿意和我聊聊，今天发生了什么吗？或者，哪怕只是描述一下那种“不好”的感觉——是像压着一块石头？还是空落落的没力气？又或是心里乱糟糟理不出头绪？（我会认真听，不评判，也不急着给答案✨）\n\n另外想轻轻告诉你：作为大学生，课业压力、人际关系、未来焦虑、甚至只是熬夜后的一场小感冒，都可能让情绪暂时“电量不足”⚡️ 这完全正常，也绝不代表你不够好、不够坚强。\n\n如果你愿意，我们也可以一起试试一个小方法：  \n👉 暂停10秒，把手放在心口，轻轻说一句：“我知道你现在很难受，我陪着你。”  \n（这是很温柔的自我安抚，很多同学反馈这样做时，心会慢慢松一点）\n\n你从来都不是一个人在面对这些。如果这种低落持续了好几天，或者影响到吃饭、睡觉、上课，也特别欢迎你联系学校的心理咨询中心——他们有专业的老师，预约方便、保密免费，很多同学都去过，回来笑着说：“原来倾诉本身，就是一种力量。”\n\n我在，一直都在 🌟  \n你想从哪开始说呢？🌱', NULL, 'openai', '2026-03-21 13:20:27');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (130, 24, 1, 1, '你好，我今天心情不太好', NULL, NULL, '2026-03-21 13:20:50');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (131, 24, 2, 1, '谢谢你愿意再次说出这句话——这本身就需要一点勇气，也说明你在认真照顾自己的感受 🌼  \n\n作为一位陪伴大学生走过许多情绪时刻的心理支持者，我想先轻轻告诉你：  \n**“心情不太好”不是软弱，也不是失败，而是一个真实的信号——你的内心在提醒你：‘我需要一点温柔、一点休息、一点被理解的空间。’**  \n\n大学生活里，可能是一门难啃的期中考试、和室友的一次沉默、对未来的不确定感、甚至只是连续几天没睡好……这些看似“小事”，叠加起来，真的会让人心里沉沉的。你不需要为这种情绪道歉，也不用急着“快点好起来”。\n\n🌱 想邀请你做一件很小的事：  \n闭上眼睛，把手轻轻放在胸口，感受自己的呼吸（不用改变它，只是陪着它）……  \n然后，在心里轻声问自己一句：  \n**“此刻，最想被听见的一句话是什么？”**  \n（可能是委屈、疲惫、孤单，或者什么都说不出——都没关系，我在这里，安静地听。）\n\n如果你愿意分享，我很想了解：  \n👉 是今天发生了什么事？  \n👉 还是这种低落像一层薄雾，说不清源头，却一直笼罩着？  \n👉 或者，你最近最累的是哪一部分？学习？人际关系？还是对自己有些失望？\n\n你不是问题，你是正在经历一段真实成长的人。而每一次愿意停下来觉察情绪，都是自我关怀的重要一步 💫  \n\n我在，不着急，慢慢来 🌟  \n你想从哪里开始说呢？', NULL, 'openai', '2026-03-21 13:20:58');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (132, 24, 1, 1, '你好，我今天心情不太好', NULL, NULL, '2026-03-21 13:21:08');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (133, 24, 2, 1, '谢谢你愿意一次又一次地告诉我——这说明你在努力照顾自己的情绪，这份觉察本身，就已经很了不起 🌼  \n\n作为一位陪伴过许多大学生走过低落时刻的心理支持者，我想先轻轻告诉你：  \n**“心情不太好”不是你的错，也不是你不够坚强；它更像身体在说：“我需要一点缓冲、一点理解、一点温柔的停顿。”**  \n\n大学生活里，那些看似平常的事——赶DDL的凌晨、小组作业里的沉默、对未来的迷茫、甚至只是食堂今天没吃到想吃的菜……都可能悄悄积累成一种沉甸甸的感觉。而你愿意停下来承认它，已经是在好好爱自己了 💫  \n\n✨ 如果此刻你愿意，我们可以一起做一件小事：  \n请深呼吸一次（慢慢吸气4秒→屏住2秒→缓缓呼气6秒），然后轻声问自己：  \n**“今天的我，最需要被谁抱一抱？如果那个人现在就在身边，我会想听他说什么？”**  \n（不用急着回答，答案可能慢慢浮现，也可能暂时没有——都很好。）\n\n我也很想更懂你一点：  \n🔹 是今天发生了某件事，让你心里突然“咯噔”了一下？  \n🔹 还是这种情绪像一层薄雾，说不清源头，但整个人都提不起劲？  \n🔹 或者，最近哪件事让你觉得“好像怎么努力都不太够”？\n\n你不需要马上理清所有，也不用担心说得“不够好”。我就在这里，安静地听，认真地陪。  \n\n你值得被理解，也值得被温柔以待 🌟  \n想从哪里开始，和我聊聊呢？🌱', NULL, 'openai', '2026-03-21 13:21:16');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (134, 25, 1, 1, '心情', NULL, NULL, '2026-03-21 13:21:44');
INSERT INTO `consultation_message` (`id`, `session_id`, `sender_type`, `message_type`, `content`, `emotion_tag`, `ai_model`, `created_at`) VALUES (135, 25, 2, 1, '你好呀～看到你只写了“心情”两个字，我轻轻放下手边的杯子，把注意力完全放在你身上 🌼  \n此刻的你，是心里像蒙了一层薄雾，有点说不清道不明？还是有某种情绪悄悄浮上来，想被看见、被轻轻接住？\n\n不用着急解释，也不用觉得“这点小事不值得说”。情绪从来不分大小，它只是在提醒你：你正在真实地生活着，经历着，感受着 🌙\n\n如果你愿意，可以和我聊聊——  \n最近有没有什么事让你心头一沉？  \n或者，是什么样的感觉让你今天特别想提起“心情”这个词？  \n（是疲惫、空落落、烦躁、委屈…还是连自己都说不太清？）\n\n我就在这里，安静听你说 💫  \n你不需要“整理好情绪”再来，本来的样子，就很好。', NULL, 'openai', '2026-03-21 13:21:54');
COMMIT;

-- ----------------------------
-- Table structure for consultation_session
-- ----------------------------
DROP TABLE IF EXISTS `consultation_session`;
CREATE TABLE `consultation_session` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '会话ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `session_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '会话标题',
  `started_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `last_emotion_analysis` json DEFAULT NULL COMMENT '最后一次情绪分析结果(JSON格式)',
  `last_emotion_updated_at` datetime DEFAULT NULL COMMENT '最后一次情绪分析更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_session` (`user_id`,`started_at`) USING BTREE,
  KEY `idx_last_emotion_updated_at` (`last_emotion_updated_at`) USING BTREE,
  CONSTRAINT `consultation_session_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='咨询会话表';

-- ----------------------------
-- Records of consultation_session
-- ----------------------------
BEGIN;
INSERT INTO `consultation_session` (`id`, `user_id`, `session_title`, `started_at`, `last_emotion_analysis`, `last_emotion_updated_at`) VALUES (20, 5, '小暖助手 - 2026/3/17 10:40:54', '2026-03-17 10:40:55', '{\"icon\": \"😐\", \"label\": \"平静\", \"keywords\": [], \"riskLevel\": 0, \"timestamp\": 1773715292073, \"isNegative\": false, \"suggestion\": \"情绪状态平稳，慢慢来就好\", \"emotionScore\": 50, \"primaryEmotion\": \"中性\", \"riskDescription\": \"当前情绪状态稳定，无需特别关注\", \"improvementSuggestions\": [\"保持规律作息\", \"适当运动\", \"与朋友交流\"]}', '2026-03-17 10:41:32');
INSERT INTO `consultation_session` (`id`, `user_id`, `session_title`, `started_at`, `last_emotion_analysis`, `last_emotion_updated_at`) VALUES (21, 5, '小暖助手 - 2026/3/17 20:50:28', '2026-03-17 20:50:29', '{\"icon\": \"😐\", \"label\": \"平静\", \"keywords\": [], \"riskLevel\": 0, \"timestamp\": 1773752608996, \"isNegative\": false, \"suggestion\": \"情绪状态平稳，慢慢来就好\", \"emotionScore\": 50, \"primaryEmotion\": \"中性\", \"riskDescription\": \"当前情绪状态稳定，无需特别关注\", \"improvementSuggestions\": [\"保持规律作息\", \"适当运动\", \"与朋友交流\"]}', '2026-03-17 21:03:29');
INSERT INTO `consultation_session` (`id`, `user_id`, `session_title`, `started_at`, `last_emotion_analysis`, `last_emotion_updated_at`) VALUES (22, 5, '小暖助手 - 2026/3/21 13:16:53', '2026-03-21 13:16:54', '{\"icon\": \"😐\", \"label\": \"平静\", \"keywords\": [], \"riskLevel\": 0, \"timestamp\": 1774070258975, \"isNegative\": false, \"suggestion\": \"情绪状态平稳，慢慢来就好\", \"emotionScore\": 50, \"primaryEmotion\": \"中性\", \"riskDescription\": \"当前情绪状态稳定，无需特别关注\", \"improvementSuggestions\": [\"保持规律作息\", \"适当运动\", \"与朋友交流\"]}', '2026-03-21 13:17:39');
INSERT INTO `consultation_session` (`id`, `user_id`, `session_title`, `started_at`, `last_emotion_analysis`, `last_emotion_updated_at`) VALUES (23, 5, '小暖助手 - 2026/3/21 13:17:47', '2026-03-21 13:17:47', '{\"icon\": \"😐\", \"label\": \"平静\", \"keywords\": [\"中性\", \"简短\", \"无情绪表达\", \"平静\", \"基础数字\"], \"riskLevel\": 0, \"timestamp\": 1735689245123, \"isNegative\": false, \"suggestion\": \"你已迈出表达的第一步，这很珍贵，慢慢来，我在。\", \"emotionScore\": 10, \"primaryEmotion\": \"平静\", \"riskDescription\": \"情绪稳定，无风险\", \"improvementSuggestions\": [\"深呼吸三次\", \"喝一杯温水\", \"伸展一下身体\", \"看看窗外的风景\"]}', '2026-03-21 13:18:19');
INSERT INTO `consultation_session` (`id`, `user_id`, `session_title`, `started_at`, `last_emotion_analysis`, `last_emotion_updated_at`) VALUES (24, 5, '小暖助手 - 2026/3/21 13:20:19', '2026-03-21 13:20:19', '{\"icon\": \"😔\", \"label\": \"困扰\", \"keywords\": [\"心情不好\", \"低落\", \"困扰\", \"疲惫\"], \"riskLevel\": 1, \"timestamp\": 1735689245123, \"isNegative\": true, \"suggestion\": \"你愿意说出来，已经很勇敢了，我在这里陪着你。\", \"emotionScore\": 47, \"primaryEmotion\": \"困扰\", \"riskDescription\": \"存在轻微负面情绪，需要关注\", \"improvementSuggestions\": [\"深呼吸三次\", \"喝一杯温水\", \"写下此刻的感受\", \"听一首舒缓的歌\"]}', '2026-03-21 13:21:12');
INSERT INTO `consultation_session` (`id`, `user_id`, `session_title`, `started_at`, `last_emotion_analysis`, `last_emotion_updated_at`) VALUES (25, 5, '小暖助手 - 2026/3/21 13:21:44', '2026-03-21 13:21:44', '{\"icon\": \"🤔\", \"label\": \"困惑\", \"keywords\": [\"中性\", \"模糊\", \"未展开\", \"待表达\", \"轻度困惑\"], \"riskLevel\": 0, \"timestamp\": 1735689245123, \"isNegative\": false, \"suggestion\": \"‘心情’这个词很轻，也很重要，我愿意慢慢听你讲完。\", \"emotionScore\": 25, \"primaryEmotion\": \"困惑\", \"riskDescription\": \"情绪未明确，需进一步表达\", \"improvementSuggestions\": [\"轻轻闭眼深呼吸\", \"写下‘心情’背后的故事\", \"喝一口温水\", \"摸摸自己的手背\"]}', '2026-03-21 13:21:54');
COMMIT;

-- ----------------------------
-- Table structure for emotion_diary
-- ----------------------------
DROP TABLE IF EXISTS `emotion_diary`;
CREATE TABLE `emotion_diary` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日记ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `diary_date` date NOT NULL COMMENT '日记日期',
  `mood_score` tinyint NOT NULL COMMENT '情绪评分(1-10)',
  `dominant_emotion` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '主要情绪',
  `emotion_triggers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '情绪触发因素',
  `diary_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '日记内容',
  `sleep_quality` tinyint DEFAULT NULL COMMENT '睡眠质量(1-5)',
  `stress_level` tinyint DEFAULT NULL COMMENT '压力水平(1-5)',
  `ai_emotion_analysis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'AI情绪分析结果(JSON格式)',
  `ai_analysis_updated_at` datetime DEFAULT NULL COMMENT 'AI分析更新时间',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `user_date_unique` (`user_id`,`diary_date`) USING BTREE,
  KEY `idx_user_diary` (`user_id`,`diary_date`) USING BTREE,
  KEY `idx_ai_analysis_time` (`ai_analysis_updated_at`) USING BTREE,
  CONSTRAINT `emotion_diary_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='情绪日记表';

-- ----------------------------
-- Records of emotion_diary
-- ----------------------------
BEGIN;
INSERT INTO `emotion_diary` (`id`, `user_id`, `diary_date`, `mood_score`, `dominant_emotion`, `emotion_triggers`, `diary_content`, `sleep_quality`, `stress_level`, `ai_emotion_analysis`, `ai_analysis_updated_at`, `created_at`, `updated_at`) VALUES (27, 5, '2026-03-17', 10, '开心', '股票今天涨了，赚了两万', '好好学习炒股', 4, 2, '{\"primaryEmotion\":\"中性\",\"emotionScore\":50,\"isNegative\":false,\"riskLevel\":0,\"keywords\":[],\"suggestion\":\"情绪状态平稳，慢慢来就好\",\"icon\":\"😐\",\"label\":\"平静\",\"riskDescription\":\"当前情绪状态稳定，无需特别关注\",\"improvementSuggestions\":[\"保持规律作息\",\"适当运动\",\"与朋友交流\"],\"timestamp\":1773738073900}', '2026-03-17 17:01:14', '2026-03-17 10:31:41', '2026-03-17 17:01:13');
INSERT INTO `emotion_diary` (`id`, `user_id`, `diary_date`, `mood_score`, `dominant_emotion`, `emotion_triggers`, `diary_content`, `sleep_quality`, `stress_level`, `ai_emotion_analysis`, `ai_analysis_updated_at`, `created_at`, `updated_at`) VALUES (28, 5, '2026-03-21', 8, '焦虑', '失恋了', '没兴趣', 3, 2, '{\"primaryEmotion\":\"焦虑\",\"emotionScore\":80,\"isNegative\":true,\"riskLevel\":2,\"keywords\":[\"焦虑\",\"失恋\",\"兴趣减退\",\"睡眠不佳\",\"情绪低落\"],\"suggestion\":\"失恋带来的痛是真实的，你不需要马上好起来。\",\"icon\":\"😰\",\"label\":\"焦虑\",\"riskDescription\":\"存在中度负面情绪，需心理疏导\",\"improvementSuggestions\":[\"深呼吸三次\",\"写下此刻最想说的话\",\"听一首温柔的歌\",\"轻轻拥抱自己\"],\"timestamp\":1735689245123}', '2026-03-21 13:24:13', '2026-03-21 13:24:03', '2026-03-21 13:24:13');
COMMIT;

-- ----------------------------
-- Table structure for knowledge_article
-- ----------------------------
DROP TABLE IF EXISTS `knowledge_article`;
CREATE TABLE `knowledge_article` (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章ID(UUID)',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章标题',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '文章摘要',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章内容',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面图片',
  `tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标签',
  `author_id` bigint DEFAULT NULL COMMENT '作者ID',
  `read_count` int DEFAULT '0' COMMENT '阅读次数',
  `status` tinyint DEFAULT '1' COMMENT '状态 1:已发布',
  `published_at` datetime DEFAULT NULL COMMENT '发布时间',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `author_id` (`author_id`) USING BTREE,
  KEY `idx_category_article` (`category_id`,`published_at`) USING BTREE,
  KEY `idx_title` (`title`) USING BTREE,
  CONSTRAINT `knowledge_article_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `knowledge_category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `knowledge_article_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='知识文章表';

-- ----------------------------
-- Records of knowledge_article
-- ----------------------------
BEGIN;
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440001', 1, '如何识别和管理焦虑情绪', '焦虑是现代生活中常见的情绪反应，学会识别和管理焦虑对心理健康至关重要。', '<p>焦虑是一种正常的情绪反应，但过度的焦虑可能会影响我们的日常生活。本文将介绍如何识别焦虑的症状，以及一些有效的管理方法。</p><h3>识别焦虑的症状</h3><ul><li>心跳加速、出汗</li><li>呼吸急促</li><li>思维混乱</li><li>难以集中注意力</li></ul><h3>管理焦虑的方法</h3><ol><li>深呼吸练习</li><li>正念冥想</li><li>适度运动</li><li>寻求专业帮助</li></ol>', '', '焦虑,情绪管理,心理健康', 1, 15, 1, '2025-09-01 10:00:00', '2025-09-01 10:00:00', '2025-09-01 10:00:00');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440002', 2, '情绪调节的五个有效策略', '掌握情绪调节技巧，让生活更加平衡和谐。', '<p>情绪调节是心理健康的重要组成部分。以下是五个经过科学验证的情绪调节策略：</p><h3>1. 认知重构</h3><p>学会从不同角度看待问题，挑战负面思维模式。</p><h3>2. 情绪标记</h3><p>准确识别和命名自己的情绪状态。</p><h3>3. 渐进式肌肉放松</h3><p>通过身体放松来缓解情绪紧张。</p><h3>4. 表达性写作</h3><p>通过写作来处理复杂的情绪体验。</p><h3>5. 社交支持</h3><p>寻求朋友和家人的理解与支持。</p>', '', '情绪调节,心理技巧,自我管理', 1, 23, 1, '2025-09-02 14:30:00', '2025-09-02 14:30:00', '2025-09-02 14:30:00');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440003', 3, '职场压力管理指南', '在快节奏的工作环境中，学会有效管理压力是职业成功的关键。', '<p>职场压力是现代工作生活中不可避免的挑战。本指南将帮助您建立有效的压力管理体系。</p><h3>识别压力源</h3><ul><li>工作量过大</li><li>人际关系紧张</li><li>职业发展焦虑</li><li>工作与生活平衡困难</li></ul><h3>压力管理策略</h3><ol><li>时间管理技巧</li><li>设定合理目标</li><li>建立支持网络</li><li>培养兴趣爱好</li><li>定期休息和放松</li></ol><h3>长期压力预防</h3><p>建立健康的工作习惯和生活方式，预防压力累积。</p>', '', '职场压力,时间管理,工作生活平衡', 1, 31, 1, '2025-09-03 09:15:00', '2025-09-03 09:15:00', '2025-09-03 09:15:00');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440004', 4, '建立健康的人际关系', '良好的人际关系是心理健康和生活幸福的基石。', '<p>人际关系质量直接影响我们的心理健康和生活满意度。本文将探讨如何建立和维护健康的人际关系。</p><h3>健康关系的特征</h3><ul><li>相互尊重和信任</li><li>有效沟通</li><li>情感支持</li><li>个人边界清晰</li></ul><h3>沟通技巧</h3><ol><li>积极倾听</li><li>表达真实感受</li><li>非暴力沟通</li><li>冲突解决</li></ol><h3>维护关系的方法</h3><p>定期联系、表达感激、共同成长、处理分歧。</p>', '', '人际关系,沟通技巧,社交能力', 1, 18, 1, '2025-09-04 16:20:00', '2025-09-04 16:20:00', '2025-09-04 16:20:00');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440005', 1, '睡眠质量与心理健康', '优质睡眠是维护心理健康的重要基础。', '<p>睡眠质量与心理健康密切相关。充足的睡眠不仅能恢复身体机能，还对情绪调节和认知功能有重要影响。</p><h3>睡眠对心理健康的影响</h3><ul><li>情绪稳定性</li><li>压力应对能力</li><li>记忆和学习能力</li><li>注意力集中</li></ul><h3>改善睡眠质量的方法</h3><ol><li>建立规律作息</li><li>创造良好睡眠环境</li><li>睡前放松活动</li><li>避免刺激性物质</li><li>适度运动</li></ol>', '', '睡眠健康,心理健康,生活习惯', 1, 27, 1, '2025-09-05 11:45:00', '2025-09-05 11:45:00', '2025-09-05 11:45:00');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440006', 2, '正念练习入门指南', '正念练习是现代心理学推荐的有效减压和情绪调节方法。', '<p>正念是一种专注于当下体验的练习方法，能够帮助我们更好地管理情绪和压力。</p><h3>什么是正念</h3><p>正念是有意识地、不带评判地关注当下时刻的能力。</p><h3>正念的益处</h3><ul><li>减少焦虑和抑郁</li><li>提高专注力</li><li>改善情绪调节</li><li>增强自我觉察</li></ul><h3>基础正念练习</h3><ol><li>呼吸观察</li><li>身体扫描</li><li>行走冥想</li><li>日常正念</li></ol><h3>练习建议</h3><p>从每天5-10分钟开始，逐渐增加练习时间。</p>', '', '正念,冥想,减压,专注力', 1, 42, 1, '2025-09-06 13:10:00', '2025-09-06 13:10:00', '2025-09-06 13:10:00');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440007', 3, '学生心理压力应对策略', '帮助学生识别和应对学习生活中的各种心理压力。', '<p>学生时期面临着学业、人际、未来规划等多重压力。掌握有效的应对策略对学生心理健康至关重要。</p><h3>常见压力源</h3><ul><li>学业成绩压力</li><li>同伴关系</li><li>家庭期望</li><li>未来规划焦虑</li></ul><h3>应对策略</h3><ol><li>合理规划学习时间</li><li>培养兴趣爱好</li><li>建立支持网络</li><li>学会放松技巧</li><li>寻求专业帮助</li></ol><h3>预防措施</h3><p>建立健康的学习习惯和生活方式。</p>', '', '学生心理,学业压力,青少年心理', 1, 36, 1, '2025-09-07 08:30:00', '2025-09-07 08:30:00', '2026-03-17 10:41:46');
INSERT INTO `knowledge_article` (`id`, `category_id`, `title`, `summary`, `content`, `cover_image`, `tags`, `author_id`, `read_count`, `status`, `published_at`, `created_at`, `updated_at`) VALUES ('550e8400-e29b-41d4-a716-446655440008', 1, '抑郁情绪的识别与应对', '了解抑郁情绪的特征，学会早期识别和有效应对。', '<p>抑郁情绪是常见的心理困扰，及早识别和干预对预防抑郁症发展具有重要意义。</p><h3>抑郁情绪的表现</h3><ul><li>持续的悲伤情绪</li><li>兴趣和愉悦感丧失</li><li>疲劳和精力不足</li><li>睡眠和食欲改变</li><li>注意力难以集中</li></ul><h3>应对方法</h3><ol><li>规律的作息时间</li><li>适度的体育锻炼</li><li>社交活动参与</li><li>专业心理咨询</li><li>药物治疗（如需要）</li></ol><h3>寻求帮助</h3><p>当症状持续超过两周时，应及时寻求专业帮助。</p>', '/files/bussiness/article/1773724956371.png', '抑郁,情绪障碍,心理治疗', 1, 32, 1, '2025-09-08 15:00:00', '2025-09-08 15:00:00', '2026-03-17 13:22:38');
COMMIT;

-- ----------------------------
-- Table structure for knowledge_category
-- ----------------------------
DROP TABLE IF EXISTS `knowledge_category`;
CREATE TABLE `knowledge_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `parent_id` bigint DEFAULT '0' COMMENT '父分类ID',
  `category_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `category_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类代码',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '分类描述',
  `sort_order` int DEFAULT '0' COMMENT '排序',
  `status` tinyint DEFAULT '1' COMMENT '状态 0:禁用 1:启用',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `category_code` (`category_code`) USING BTREE,
  KEY `idx_parent_id` (`parent_id`) USING BTREE,
  KEY `idx_sort_order` (`sort_order`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='知识文章分类表';

-- ----------------------------
-- Records of knowledge_category
-- ----------------------------
BEGIN;
INSERT INTO `knowledge_category` (`id`, `parent_id`, `category_name`, `category_code`, `description`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES (1, 0, '心理健康基础', NULL, '心理健康基础知识和概念.', 30, 1, '2025-09-04 12:50:03', '2025-09-13 11:48:16');
INSERT INTO `knowledge_category` (`id`, `parent_id`, `category_name`, `category_code`, `description`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES (2, 0, '情绪管理', NULL, '情绪识别、调节和管理技巧', 40, 1, '2025-09-04 12:50:03', '2025-09-13 11:48:16');
INSERT INTO `knowledge_category` (`id`, `parent_id`, `category_name`, `category_code`, `description`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES (3, 0, '压力缓解', NULL, '压力来源分析和缓解方法', 20, 1, '2025-09-04 12:50:03', '2025-09-13 11:48:16');
INSERT INTO `knowledge_category` (`id`, `parent_id`, `category_name`, `category_code`, `description`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES (4, 0, '人际关系', NULL, '人际交往和关系处理', 10, 1, '2025-09-04 12:50:03', '2025-09-13 11:48:16');
COMMIT;

-- ----------------------------
-- Table structure for sys_file_info
-- ----------------------------
DROP TABLE IF EXISTS `sys_file_info`;
CREATE TABLE `sys_file_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '文件ID，主键自增',
  `original_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原始文件名（用户上传时的文件名）',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件访问路径（服务器存储路径）',
  `file_size` bigint NOT NULL DEFAULT '0' COMMENT '文件大小，单位：字节',
  `file_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件类型（IMG/PDF/TXT/DOC/XLS等）',
  `business_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '业务类型（用于区分文件用途，如：avatar/document/attachment）',
  `business_id` char(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '业务对象ID（关联的业务数据主键）',
  `business_field` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '业务字段名（对应业务表中的字段名）',
  `upload_user_id` bigint DEFAULT NULL COMMENT '上传用户ID（记录谁上传的文件）',
  `is_temp` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否临时文件（0:否 1:是）',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态（0:删除 1:正常）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `expire_time` datetime DEFAULT NULL COMMENT '过期时间（仅对临时文件有效）',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_business` (`business_type`,`business_id`) USING BTREE,
  KEY `idx_upload_user` (`upload_user_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_temp_expire` (`is_temp`,`expire_time`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='系统文件信息表';

-- ----------------------------
-- Records of sys_file_info
-- ----------------------------
BEGIN;
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (46, '7487e74da9ec1ee07b5064348942b2ca.png', '/files/bussiness/article/1756963989972.png', 178205, 'IMG', 'ARTICLE', 'b51ecba7-db3c-4a30-84ab-3a19e1e8264b', 'cover', 1, 0, 1, '2025-09-04 13:33:10', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (47, '7487e74da9ec1ee07b5064348942b2ca.png', '/files/bussiness/article/1756964062385.png', 178205, 'IMG', 'ARTICLE', 'null', 'cover', 1, 0, 1, '2025-09-04 13:34:22', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (48, '7487e74da9ec1ee07b5064348942b2ca.png', '/files/bussiness/article/1756964101109.png', 178205, 'IMG', 'ARTICLE', 'e26ad80e-87b2-490f-87c3-2d5f981ba7bf', 'cover', 1, 0, 1, '2025-09-04 13:35:01', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (49, '7487e74da9ec1ee07b5064348942b2ca.png', '/files/bussiness/article/1756964116665.png', 178205, 'IMG', 'ARTICLE', '8d79085d-4686-4af7-813d-4f97c936ff3e', 'cover', 1, 0, 1, '2025-09-04 13:35:17', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (50, 'image323232s.jpg', '/files/temp/1757670438125.jpg', 7727, 'IMG', 'USER_AVATAR', '1', 'avatar', 1, 0, 0, '2025-09-12 17:47:18', '2025-09-13 17:47:18');
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (51, 'Untitled.jpg', '/files/temp/1757670832161.jpg', 7393, 'IMG', 'USER_AVATAR', '1', 'avatar', 1, 0, 0, '2025-09-12 17:53:52', '2025-09-13 17:53:52');
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (52, 'ima9897ges.jpg', '/files/temp/1757670856780.jpg', 4977, 'IMG', 'USER_AVATAR', '1', 'avatar', 1, 0, 0, '2025-09-12 17:54:17', '2025-09-13 17:54:17');
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (53, 'image323232s.jpg', '/files/bussiness/user_avatar/1757687320361.jpg', 7727, 'IMG', 'USER_AVATAR', '1', 'avatar', 1, 0, 0, '2025-09-12 22:28:40', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (54, '0a157ddd8a7070c5240fb3ad23a5fc38.jpeg', '/files/bussiness/article/1757687894684.jpeg', 135321, 'IMG', 'ARTICLE', '550e8400-e29b-41d4-a716-446655440008', 'cover', 1, 0, 1, '2025-09-12 22:38:15', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (55, 'Unti555tled.jpg', '/files/bussiness/user_avatar/1757816752928.jpg', 6389, 'IMG', 'USER_AVATAR', '2', 'avatar', 2, 0, 1, '2025-09-14 10:25:53', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (56, '2729290848.png', '/files/bussiness/user_avatar/1773714172803.png', 408654, 'IMG', 'USER_AVATAR', '1', 'avatar', 1, 0, 1, '2026-03-17 10:22:53', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (57, '2.png', '/files/bussiness/user_avatar/1773714516131.png', 34526, 'IMG', 'USER_AVATAR', '5', 'avatar', 5, 0, 1, '2026-03-17 10:28:36', NULL);
INSERT INTO `sys_file_info` (`id`, `original_name`, `file_path`, `file_size`, `file_type`, `business_type`, `business_id`, `business_field`, `upload_user_id`, `is_temp`, `status`, `create_time`, `expire_time`) VALUES (58, '2.png', '/files/bussiness/article/1773724956371.png', 34526, 'IMG', 'ARTICLE', '550e8400-e29b-41d4-a716-446655440008', 'cover', 1, 0, 1, '2026-03-17 13:22:36', NULL);
COMMIT;

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint DEFAULT NULL COMMENT '性别 0:未知 1:男 2:女',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `user_type` tinyint DEFAULT '1' COMMENT '用户类型 1:普通用户 2:管理员',
  `status` tinyint DEFAULT '1' COMMENT '状态 0:禁用 1:正常',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE,
  UNIQUE KEY `email` (`email`) USING BTREE,
  UNIQUE KEY `phone` (`phone`) USING BTREE,
  KEY `idx_username` (`username`) USING BTREE,
  KEY `idx_user_type` (`user_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户表';

-- ----------------------------
-- Records of user
-- ----------------------------
BEGIN;
INSERT INTO `user` (`id`, `username`, `email`, `phone`, `password`, `nickname`, `avatar`, `gender`, `birthday`, `user_type`, `status`, `created_at`, `updated_at`) VALUES (1, 'admin', 'admin@example.com', '13123456789', '$2a$10$qUjCfQLqf9qVt1w1LDoaj.f5TUzBYcXh3FNNA0BhoQ54Vv2cSUt7K', '系统管理员', '/files/bussiness/user_avatar/1773714172803.png', 1, '2019-09-02', 2, 1, '2025-08-30 12:00:01', '2026-03-17 13:33:11');
INSERT INTO `user` (`id`, `username`, `email`, `phone`, `password`, `nickname`, `avatar`, `gender`, `birthday`, `user_type`, `status`, `created_at`, `updated_at`) VALUES (5, 'user', '123@qq.com', '18666666666', '$2a$10$WmAdTwjY9HLu4uITi6cl7.kMv8YPvNjcCd7DLg.r28H3E07xvZQ0e', '小同学', '/files/bussiness/user_avatar/1773714516131.png', 0, NULL, 1, 1, '2026-03-17 10:28:20', '2026-03-17 10:28:39');
COMMIT;

-- ----------------------------
-- Table structure for user_favorite
-- ----------------------------
DROP TABLE IF EXISTS `user_favorite`;
CREATE TABLE `user_favorite` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `article_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章ID',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `user_article_unique` (`user_id`,`article_id`) USING BTREE,
  KEY `article_id` (`article_id`) USING BTREE,
  CONSTRAINT `user_favorite_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_favorite_ibfk_2` FOREIGN KEY (`article_id`) REFERENCES `knowledge_article` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户收藏表';

-- ----------------------------
-- Records of user_favorite
-- ----------------------------
BEGIN;
INSERT INTO `user_favorite` (`id`, `user_id`, `article_id`, `created_at`) VALUES (8, 5, '550e8400-e29b-41d4-a716-446655440008', '2026-03-17 10:36:04');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:forEach var="chat" items="${chatHistory}">
    <c:choose>
        <c:when test="${chat.sender eq member.memberNickname}">
            <div class="message sender">
                <span class="text">${chat.message}</span>
                <span class="time">(${chat.created_At.toString().replace('T', ' ').substring(0, 16)})</span>
            </div>
        </c:when>
        <c:otherwise>
            <div class="message receiver">
                <span class="sender">${chat.sender}</span> :
                <span class="text">${chat.message}</span>
                <span class="time">(${chat.created_At.toString().replace('T', ' ').substring(0, 16)})</span>
            </div>
        </c:otherwise>
    </c:choose>
</c:forEach>

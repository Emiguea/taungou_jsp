package com.taungou.exception;

public class DatabaseException extends RuntimeException {
    private static final long serialVersionUID = 1L;

    private String operation;
    private String sqlState;
    private int errorCode;

    public DatabaseException(String message) {
        super(message);
    }

    public DatabaseException(String message, Throwable cause) {
        super(message, cause);
    }

    public DatabaseException(String operation, String message, Throwable cause) {
        super(message, cause);
        this.operation = operation;
    }

    public DatabaseException(String operation, String message, String sqlState, int errorCode, Throwable cause) {
        super(message, cause);
        this.operation = operation;
        this.sqlState = sqlState;
        this.errorCode = errorCode;
    }

    public String getOperation() {
        return operation;
    }

    public void setOperation(String operation) {
        this.operation = operation;
    }

    public String getSqlState() {
        return sqlState;
    }

    public void setSqlState(String sqlState) {
        this.sqlState = sqlState;
    }

    public int getErrorCode() {
        return errorCode;
    }

    public void setErrorCode(int errorCode) {
        this.errorCode = errorCode;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("DatabaseException");
        if (operation != null) {
            sb.append(" [操作: ").append(operation).append("]");
        }
        sb.append(": ").append(getMessage());
        if (sqlState != null) {
            sb.append(" (SQLState: ").append(sqlState).append(")");
        }
        return sb.toString();
    }
}

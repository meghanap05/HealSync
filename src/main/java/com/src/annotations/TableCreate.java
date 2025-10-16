package com.src.annotations;

import java.lang.reflect.Field;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class TableCreate {

	public static void createTable(Class<?> cl, Connection conn) {
        if (!cl.isAnnotationPresent(NewEntity.class)) return;

        NewEntity entity = cl.getAnnotation(NewEntity.class);
        String tableName = entity.tableName();

        try {
            DatabaseMetaData meta = conn.getMetaData();
            ResultSet rs = meta.getTables(null, null, tableName.toUpperCase(), null);

            if (rs.next()) {
                Statement st = conn.createStatement();
                ResultSet countRs = st.executeQuery("SELECT COUNT(*) FROM " + tableName);
                countRs.next();
                int rowCount = countRs.getInt(1);

                if (rowCount > 0) {
                    System.out.println("Table " + tableName + " exists and has data. Skipping creation.");
                    return; 
                } else {
                    System.out.println("Table " + tableName + " exists but is empty. Dropping and recreating.");
                    st.executeUpdate("DROP TABLE " + tableName);
                }
            } else {
                System.out.println("Table " + tableName + " does not exist. Creating now.");
            }

            StringBuilder sql = new StringBuilder("CREATE TABLE " + tableName + " (");

            Field[] fields = cl.getDeclaredFields();
            for (Field f : fields) {
                if (f.isAnnotationPresent(NewColumn.class)) {
                    NewColumn col = f.getAnnotation(NewColumn.class);
                    sql.append(col.name()).append(" ");

                    if (f.getType().equals(String.class)) {
                        sql.append("VARCHAR(").append(col.length()).append(")");
                    } else if (f.getType().equals(int.class)) {
                        sql.append("NUMBER");
                    } else if (f.getType().equals(boolean.class)) {
                        sql.append("CHAR(1)");
                    } else if (f.getType().equals(java.time.LocalDateTime.class) || f.getType().equals(java.time.LocalTime.class)) {
                        sql.append("TIMESTAMP");
                    } else {
                        sql.append("VARCHAR(255)");
                    }

                    if (!col.nullable()) sql.append(" NOT NULL");
                    if (col.primaryKey()) sql.append(" PRIMARY KEY");
                    sql.append(", ");
                }
            }

            sql.setLength(sql.length() - 2);
            sql.append(")");

            try (Statement st = conn.createStatement()) {
                st.executeUpdate(sql.toString());
                System.out.println("Table created: " + tableName);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
	
}

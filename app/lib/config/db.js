import mongoose from "mongoose";

export const ConnectDB = async () => {
  try {
    if (mongoose.connections[0].readyState) {
      // Already connected
      return;
    }
    await mongoose.connect(
      "mongodb://admin:password@mongodb:27017/to-do?authSource=admin"
    );
    console.log("MongoDB Connected");
  } catch (err) {
    console.error("DB Connection Error:", err);
  }
};

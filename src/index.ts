import express from "express"
import { PrismaClient } from "@prisma/client"

const app = express()
const prisma = new PrismaClient()

app.get("/",async (req,res)=>{
        const result = await prisma.user.findMany({
    })
    res.json({
        message: result
    })
})

app.post("/",async (req,res)=>{
    const result = await prisma.user.create({
        data:{
            username:  Math.random().toString(),
            password:   Math.random().toString()
        }
    })
    res.json({
        message: result
    })
    
})


app.listen(3000,()=>{
    console.log("server started at 3000")
})
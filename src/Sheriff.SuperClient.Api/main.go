package main

import (
	"log"
	"os"

	"github.com/gofiber/fiber/v2"
)

func main() {
	app := fiber.New(fiber.Config{
		AppName: "Sheriff.SuperClient.Api",
	})

	app.Get("/health", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"status":  "ok",
			"service": "Sheriff.SuperClient.Api",
			"version": "0.1.0",
		})
	})

	app.Get("/api/v1/client", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"product": "Sheriff.SuperClient",
			"message": "Fiber API ready for client integration",
		})
	})

	port := os.Getenv("PORT")
	if port == "" {
		port = "3000"
	}

	log.Printf("Sheriff.SuperClient.Api listening on :%s", port)
	log.Fatal(app.Listen(":" + port))
}

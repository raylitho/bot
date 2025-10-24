import discord
from discord.ext import commands
import random

# Replace with your secret key
SECRET_KEY = "YOUR_SECRET_KEY"

# Intents and bot setup
intents = discord.Intents.default()
intents.messages = True
bot = commands.Bot(command_prefix="!", intents=intents)

@bot.event
async def on_ready():
    print(f"Logged in as {bot.user.name}")
    def generate_keys():
        keys = []
        for _ in range(10):  # Generate 10 random keys
            random_numbers = ''.join(random.choices('0123456789', k=5))
            keys.append(f"ray{random_numbers}")
        return keys

    # Example usage
    random_keys = generate_keys()
    print("Generated keys:", random_keys)
@bot.command()
async def advertise(ctx, key: str, *, advert: str):
    if key == SECRET_KEY:
        await ctx.send(f"Advertisement by {ctx.author.mention}: {advert}")
    else:
        await ctx.send("Invalid key. You are not authorized to advertise.")

# Replace with your bot token
TOKEN = "YOUR_ACCOUNT_TOKEN"
used_key = False

@bot.command()
async def use(ctx, key: str):
    global used_key
    if key == SECRET_KEY:
        used_key = True
        await ctx.send("Key accepted. You can now use the bot.")
    else:
        await ctx.send("Invalid key. Access denied.")

@bot.command()
async def advertise(ctx, *, advert: str):
    if used_key:
        await ctx.send(f"Advertisement by {ctx.author.mention}: {advert}")
    else:
        await ctx.send("You must use the correct key first with the /use command.")

bot.run(TOKEN)

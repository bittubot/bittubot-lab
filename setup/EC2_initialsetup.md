

# EC2 first serve, 2026-12-23

## Setup initial code pull
sudo -iu ubuntu
sudo shutdown -h +240
ssh-keygen -t ed25519 -f ~/.ssh/bittubot_deploy -N "" -C "ec2-deploy"
cat ~/.ssh/bittubot_deploy.pub

-- Add the key to Deploy Keys in GitHub

export GIT_SSH_COMMAND="ssh -i ~/.ssh/bittubot_deploy"
git clone git@github.com:bittubot/bittubot-lab.git

## Start the Server

sudo mkdir -p /opt/dlami/nvme/hf
cd ~/bittubot-lab/serving/sglang
sudo HF_CACHE=/opt/dlami/nvme/hf ./run.sh
sudo docker logs -f sglang

## Send Request
curl -s http://127.0.0.1:30000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"Qwen/Qwen3-8B","messages":[{"role":"user","content":"In one sentence, what is continuous batching?"}],"max_tokens":80,"chat_template_kwargs":{"enable_thinking":false}}' \
  | python3 -m json.tool
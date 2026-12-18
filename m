Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633007;
	b=swTvc6fumRaCCITD4IOvuWzydEe6YucMhRqohopGYnzI93Kjvo5Ng8HSFBZ/Ih/dtjbZ
	 DtzbBzQB6Ht+JUfqxHRK4sBOCJkca231YlEi++YZ+UYO3VervM9PP499adPY6dzf4zc8Z
	 dHcrfheb2XyT9WdOgZYGcq+6MwbkambfRSzuN/52Plzk/URLahp5i99hcMDjc2EOkF+Lj
	 ztBDTo/DQ2AkUbNsc5msftv474PDZqoVZAoXSADurC2TMW7rt/OSebvYoqp8zOr1NtURO
	 B/NxRrydRFHfO/sAlh1R1bX+HnV4t4Rpkwm1BybbcdN/r6TEbUIBzWo6e9HWsN31Ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZvCUIZo5y35+yJkQA3yQgaNXozsYi9GKil/4kpK0OGU=;
	b=onsICWTNYvLjBl+5p34gTSqGybAStpYL4BDXYqz6Gbh+leMnYp0IgF5MEdyJprpHR4Z9
	 is8p/cI2J+84UqupHKFLTCNOW8ApjTkV1fCpzEUozQcp7pErVwGzsZwtu4TTaDVIyruUS
	 q2r3TgZ+qX/qKdZUSTgljHZKNiAfbXsuk7+bbhKDj70GeOUq18mwiuRCGKWW6dCE4WJ1x
	 Yixth/KZq3Jpc1kP6FJTFCOF5X0naZ55iGGvSYXydD7Y22bHf77LTWZQkDshtJNjya1qW
	 qQgixsXh1sbnt8PItw/6ntySIgOrQvaadbOTgMpMYa0Q4DW7q5kiPk/9cuDsk/O6/8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTfrdLn4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B3E606A32D;
	Fri, 18 Dec 2026 22:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTfrdLn4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E7A1F000D9;
	Fri, 18 Dec 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633007;
	bh=ZvCUIZo5y35+yJkQA3yQgaNXozsYi9GKil/4kpK0OGU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PTfrdLn4vcz+2BteBVV/3fjSkMaLNbg9bTdxOyT7JHmtyIbVRpOXP1w+ujnytCVa+
	 Pa/sZbr6qCsyaVQweCcMCfzQmdTUhXR1YE76IVUnU/KKY/+M0Q2O2biIIi8s0J8IDo
	 sN2vZx5wG8WWvzKD3ilV3gaweVyvAMCMc98Zt5wvQRHSiAaAZBOA9SKflqAptx/h+X
	 //1Y0XO2/8s8/0BDpwtFFtK3RDrMfajSN4d5triZaUAW/2jCzWS2Au+0GIkPtvAmGr
	 BbX8oUoD2YKDUgNA9shmf6U1NsiPT1v8htB9GF9cIG6T6cXRGK0+xkFgP/BqL9wZ87
	 kmVOS5+o+T0hA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D32392ED71;
	Fri, 18 Dec 2026 22:30:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: atlantic: unregister hwmon before freeing netdev
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763300575.1990498.11141044071842292054.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 22:30:05 +0000
References: <tencent_18F034C5E1FCA843BE81B5E944881A60AF0A@qq.com>
In-Reply-To: <tencent_18F034C5E1FCA843BE81B5E944881A60AF0A@qq.com>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: sukhdeeps@marvell.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@roeck-us.net, linux-hwmon@vger.kernel.org, yuanfuxie@stu.pku.edu.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 12:20:14 +0000 you wrote:
> aq_pci_remove() frees aq_hw and the netdev containing aq_nic. However,
> devres unregisters the hwmon device only after aq_pci_remove() returns.
> A concurrent read of a temperature attribute in sysfs can therefore
> access freed memory.
> 
> Static analysis identified this lifetime mismatch. The QEMU test on
> Linux 7.4-rc6 (292ac9b693fa) used a hardware stub and a kretprobe that
> delayed devres cleanup by three seconds. KASAN reported the same
> use-after-free in all three runs with the unmodified Atlantic driver.
> 
> [...]

Here is the summary with links:
  - [net] net: atlantic: unregister hwmon before freeing netdev
    https://git.kernel.org/netdev/net-next/c/437253800149

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



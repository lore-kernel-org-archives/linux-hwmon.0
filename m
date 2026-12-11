Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959520;
	b=Y1ntywkdyWLjLe2tSM7QF+fGvsq4C/WezSul214x6qGlkCOH8DCE6R5iBt0M89HvAdgI
	 PEAff99DHvbQncRBn9dUonZ1AeV2oVia4MudMRk4nMCLkmz8BP0oqhomQ1RV/2mvOlBV+
	 SNX/65tnCf3C19pfIyEMumrLzrByHQfLZ2ceZn2LOk59UVO5XLsZ2X77X3Ia9xxzvBF0v
	 aqDaPCC6GS3MQAIP8uPyP0s2ylJL2LImmp/vPaJw9Nm21P1YfTyZwVv1/KJYafjxX3ECJ
	 RATWmw/GGDW7Ke4yqPvnW8LMWuoi/pF3s7DXF7Nw+6fsNcif2JRD6GVO5F0RpyDVwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x354vRk4V1sBAMZAsAYnd9LNNinavKZIA57wwY9Q0GU=;
	b=5t3CzV7u+XKsVTLQGeeqlsXuCEg+QrIqHyS1tIGmYkC5ELD1TVVPGtD4fTeGFLiSOeM3
	 OTIUxkgkyIM/q9mkMApikphDPt/wTAn5DsXf09UwtibQFYhJdIzX5eSpY3qdrZzHXs0G6
	 Kd7mcew7a3evhwLhAuWCvzANx3cvjj6Ngsmllctq5vAK3Mntl9NftUBbByieM5DI1geYp
	 uclOk/wVOSxQ8CHK0SrNothkksQhS01W1/e3rrjomh4L2n8SqDYeVd42S1qYoJtDx1atZ
	 jPtfWdPnl62vsT0hHt/LSEQzP1+dobeaUMHG7sI6KKmvQnC0AZTyhUq2XeyafvoLV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHVyXStW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6740F606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 03:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHVyXStW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BA11F0092B;
	Fri, 11 Dec 2026 03:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959520;
	bh=x354vRk4V1sBAMZAsAYnd9LNNinavKZIA57wwY9Q0GU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hHVyXStWk0rb8K/XnLLE940frJ/0LhflCLDljMZZFzmu91+F7V2XgLNjCvab9T+s4
	 mvbfj3w50l6fibAV+HxL98wIYHyycwpmTWsIjecl0GFghALCm5hlmAhJHn8Ywcn2G0
	 iO1OOMvOprpyS6K6sh7UUVfve7ImKuSdLyvQutiLedhKnAgRxfLXp0QINq5unIJuoT
	 JtZjZ0GH56f/XENEav6wBSMz4H7/BtKkWvdo0+5ym3mreej5t3B3tDyCT0GgRKBoFq
	 74Tn4JUIWx9oq+rnGybu1WXkwsM/OiDurEUA7kLn42tRFTmyAzS92giw0x2Hkqzb3v
	 InWv0v4dn8Fmw==
Message-ID: <sashiko-outbox-262482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bart Van Assche" <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211031744.1496331-1-bvanassche@acm.org>
References: <20261211031744.1496331-1-bvanassche@acm.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:25:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: commit message has Gerrit Change-Id and Author/Sign-off
  mismatch
--

commit 8d32d944f3a81a84b0d305a5fe91024d57abf327
Author: Bart Van Assche <bvanassche@acm.org>

> hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
>
> npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> module loop, and passes that pointer to devm_request_irq(). Because
> request_irq() stores the `devname` pointer directly in `irqaction->name`
> without copying the string, every loop iteration overwrites the buffer
> and returning from npcm7xx_pwm_fan_probe() leaves all eight
> `irqaction->name` pointers dangling on reused stack memory.
>
> Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> dereferences those dangling stack pointers and exposes corrupted stack
> bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
>
> Remove the stack buffer and allocate a persistent per-IRQ string with
> devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> failure. Because devres releases resources in reverse registration
> order, devm_request_irq() frees each IRQ before devres frees the
> corresponding devm_kasprintf() string on probe failure or device detach.
>
> Developed and verified using Jetski (KUnit KASAN/PROVE_LOCKING tests
> on x86_64 QEMU, plus arm64, arm, and x86_64 builds with W=3D1,
> KCFLAGS=3D-W, sparse, smatch, and arm64 checkstack).
>
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Cc: stable@vger.kernel.org
> Change-Id: I5f234f7ffe0ec9cf924ef1d691f0fcafee4c0edf
> Signed-off-by: Bart Van Assche <bvanassche@google.com>

[Severity: Low]
Should the Gerrit Change-Id trailer be removed before upstream submission?
It triggers a checkpatch error, and Documentation/hwmon/submitting-patches.=
rst
requires patches to pass checkpatch --strict without errors or unexplained
warnings.

The Author email (bvanassche@acm.org) also differs from the Signed-off-by
email (bvanassche@google.com), which triggers a checkpatch warning and shou=
ld
either be aligned or explained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211031744.1496=
331-1-bvanassche@acm.org?part=3D1

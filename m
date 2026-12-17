Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518186;
	b=x14IG70whkJLcH0q0WywEnZP5khpJxgwzYXO8B3WpQDf6nOgMBtKY2JSsVYziCHIi+ch
	 CKsQh+K9LQ+xMxhY98WY0rXhuNB3KdilYBqdxPH6iudrCaQ3FPITcDWsLkIWeVVC4MwZ+
	 SsmT9BGIqpIFbxFAyURAFz41D91MbYKv2rgk4RFKWsZ+fLaHL3mm0hKTVQuNcjC5oxD5K
	 3N5KI8Q1LEYepePHOMen12Z7FXDamkpgU7zelgghMmUkVhtTI/6yVfmfDrLnOsFRVvlDE
	 qIYlDDDzHWho8Hfmm87Wq+R9o6noJRjH7weR60TiUcyfnmq+X8vy/elFz1AH8Ze7jOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BB1aikBo9LEE91tWacU1P39mQXQrGjSMoDsQduPiguk=;
	b=EsBzMn7FX3UDkVV80cAfmNx+sU37mOrSZuGzVp/evQvQ71qtAQoh/gSOr9QNhN8sXtpX
	 HngsRpL7+aEHXv2jqPJsEZJSuqouzBIK9pfxs6q3CDpiM6nXjdrNr5zSqiisLFHFkUmBv
	 mNOVAF682abZKiDzmngn0/zXV1pjvtEQon084YUc581/3ojqPqp57c62yXCSOjIqqJvxx
	 Yr5sT0PRf4P8Niu+aMXU02FhG5SjQ61Y0TBAHyEcTvBWBlLrssW990oJF4Lb4BkWVWKUX
	 5CEldA5CbRnq6X0y9jXEifE0ijmS7kjoEgS0Fo8ieIJodF0B4laNDBEMt2A+m/3HB+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gXf/niMI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F51606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 14:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXf/niMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99BEB1F00936;
	Thu, 17 Dec 2026 14:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518185;
	bh=BB1aikBo9LEE91tWacU1P39mQXQrGjSMoDsQduPiguk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXf/niMIUTHkVdkDC/FNWgPIPvApcYFsP2c7xLb7BxHjGPy49g0tC9UdmFfoAETFU
	 gTK0DHkJPxX6fMHO5lO6g4pFPqhb0QPh/0t55rbZrgcr98/Y4F/jHILWQuZgLskYJl
	 W2c+jiEkD17gKkXH3m/CzUTlx2GPPqtZ51yGdkCztxWqLcD4jOxsPP2ohBi95UcJut
	 qrdj7R3Co1k95tmuyUjaK7Gvi9ro/K2hF/5VXkzyQ+m0ggNNNxqOqOrnlWMGjkCllH
	 LlxK7ld8jicdnkaLOluPVlUCplQ5tSYEOntRb4wv/tLrD5VyMOnF3upKRl/gHFcoOm
	 GOAWnASo42aow==
Message-ID: <sashiko-outbox-275495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (xgene) fix teardown race in
 xgene_hwmon_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261217142621.2183503-1-shunsheng1218@gmail.com>
References: <20261217142621.2183503-1-shunsheng1218@gmail.com>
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
Date: Thu, 17 Dec 2026 14:36:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: xgene: Fixes tag cites wrong commit 2ca492e22cb7
--

commit d96da24b85debb9c074d947e3a4778f278df6dbd
Author: Yaohan Li <shunsheng1218@gmail.com>

> hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
>
> Commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
> xgene_hwmon_remove due to race condition") added cancel_work_sync() to
> xgene_hwmon_remove(), but async_msg_fifo is still freed before the
> mailbox channel. An RX callback (xgene_hwmon_rx_cb() or
> xgene_hwmon_pcc_rx_cb()) firing before mbox_free_channel() or
> pcc_mbox_free_channel() can push into the freed FIFO and queue
> ctx->workq again right before devres frees ctx.
>
> Moving cancel_work_sync() after freeing the channel is not enough on its
> own, since in ACPI PCC mode xgene_hwmon_evt_work() reads
> ctx->pcc_chan->shmem, which pcc_mbox_free_channel() unmaps.
>
> Unregister the hwmon device first, use disable_work_sync() to drain
> ctx->workq and block further queueing while the channel and PCC shared
> memory are still valid, then free the mailbox channel, and free
> async_msg_fifo last.
>
> Fixes: 2ca492e22cb7 ("hwmon: (xgene) Fix crash when alarm occurs before d=
river probe")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 2ca492e22cb7
("hwmon: (xgene) Fix crash when alarm occurs before driver probe") did not
touch xgene_hwmon_remove() or introduce the async_msg_fifo and ctx->workq
use in xgene_hwmon_rx_cb() and xgene_hwmon_pcc_rx_cb().

The teardown ordering bug has been present since the driver was added, and
commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
xgene_hwmon_remove due to race condition") left it incomplete.  Should this
tag be:

  Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217142621.2183=
503-1-shunsheng1218@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698260;
	b=1bVIdifnfWPaGPMwpjzGe5dsZXyM4JhEnsELbBlt2PA1GqzjqWsgwTNrca1A1xKqOHxu
	 mABq6YnSj9BrD6wWzzybDbbRGhU2TqJ3VrezNN0S3UGnfmfvBBlE/qs4znfqDZrixCzZ6
	 E6aP2oMqFGVbDZMPZBUPsgsAa8oiaCJSS6DHtTTSDTt3w5mn8ZhOnysfaCqA0cOc9/zBR
	 JXTrXJUZ7mvS7y0i+DfdOnwNcF6PNR2whTYhc8Sc7jEqI+oUHwKqRaLokucFPMezY0csZ
	 7AaZlJdrcCwKJIgpJprZjxvKvncE/n9w/X2rGnru+O1G+eQFH9hXhD6geo3qFTeFbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VIJmHz7TXhAEx5LZeLnngpkKM7VaxiWV0550dAAZzco=;
	b=e0epZWSiVHhHM0Q+XjXy2+41cK73xRdT1qL2+HO5aOVj0NI4R4D4PVyzorkDEAiUN+6b
	 EA/tRr4Z+SDElnJK4EOyhNpzKI57ChmXLq73fr/K/F2GZO9/TCMM4KRqpmye06q5/W77X
	 XpF4lkjG9KcR3Ev3/RKFNO+Ot5cl/xjg++U6ndTw/2Crp/7gzmPXp//JORORJQxmsLdqW
	 h7xQr6YqrThdedLK+iZ4K3sneyQHuSGuZDujKD6anbGoRc5MYLQJXTxPE8UpJ2o2QdF0R
	 kaDIL5WNab1xZE3WFuVgCx48vTT8+E8au0z71o3vjaLtsCrzb3FgnWpRy/PZ64xiwkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFAfMqOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCEA606A32F;
	Sat, 19 Dec 2026 16:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFAfMqOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19CE1F000E4;
	Sat, 19 Dec 2026 16:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698260;
	bh=VIJmHz7TXhAEx5LZeLnngpkKM7VaxiWV0550dAAZzco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFAfMqOe+YgwCfxevRJT4ProDIjIlLPI7R9Go3ghF0lgxWzCtIJXsYKMFTF3OPE0t
	 /Z8aGCjTHOZdJYkARTGddB9iJPMPhsdJKC/oB+rLzLvfhVcFXo6nyAkVa+y7pfRSpF
	 AFWTRA9hfAGmo6iwDKGFyc5pSmjKlOJc88nhuV3rH8VGZpIaVmdPsv0ApkqcGVrpka
	 k4lXvrqx+DKGWW4WA9STifu/WojHCW5aRHjIJMzKCRqn18sA39PK9zXUI6GCSjmzdT
	 DHmfILUz4w+V4ME57uemdlsdU7toU6xdO8ZkgJkjS4178IHgTacfN6Pw6mXo/OvtvD
	 g7O9cX+fEn+4Q==
Message-ID: <sashiko-outbox-279672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/3] hwmon: register inputs as IIO channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: linux-hwmon@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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
Date: Sat, 19 Dec 2026 16:37:39 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("hwmon: register inputs as IIO channels"): 9 potential issues
  (1 High, 5 Medium, 3 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219162102.2579=
1-1-pmazzini@gmail.com

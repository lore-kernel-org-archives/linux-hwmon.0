Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268024;
	b=NnvboQfSUm9+qDG+/u5L4yUhKY7UlT4kEMxDGJ3pik9hKL6hIekjtHmkVyxqBcxKupZc
	 OVFjB2OjESVxhzjPGqNMBCod9bKFAKWbZ4+6PSx6mknzmyytH6ETyKcOIxuPMmGTDS+EE
	 zLmosLkuSDjQzmfdUqUWTpgYc9nVJDmWUhnCJqBkRX5yAL8XiRUo3vHe/0YegKrMk74f6
	 1XL2woROdhBjzMFugKWHIbSgI8ZfH4wnt8HThyL1tMwBEhd5K9B677eGEQojEu2e79zMJ
	 daXFHmQKg3zZXLSXxDXD9CeDy6eS90af5ekNa7VPtb9qBxo3mW4v/KtUGrr9Tqh+SBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sMRQPWN2Nn3BMwAbdUpKk1nIa8O04b2xZhwUgTmTwak=;
	b=vBM7SKxjsccmX0obuj+QNyWVDinOSxIUNiOGaQ5CmAqGYqNtWYiLVqbqbRxCcQrHwHRM
	 BJVgJOXWVMsPp47brzUKJT7r3/fRc7nV6ZNpblhvQDAD7HHapKzcsONAkk0+psA13zfhF
	 4HGFBDIuQNgOSsHEGf7dSYq84XvW2g3yG/oiq4hYtxQZLQRvsrTZ4HiFRFk9suBVopsN6
	 exQNEeG5GmmBHfuT4qlT/P/7O/jPcqndOjXF9EnXCJoqhaG206NFtanFcIZIq5ipgco8u
	 GaB8rIBDz9/zkgo/8WgSkj/S6es/gU0xKXvGB22vmEsXTrTlVBpt9qIOO6AzyAohIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJVJRRcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB50606A685
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 17:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJVJRRcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01E41F00936;
	Mon, 14 Dec 2026 17:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268023;
	bh=sMRQPWN2Nn3BMwAbdUpKk1nIa8O04b2xZhwUgTmTwak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJVJRRcDoxDtfynqAkzUc7FHFIPBDn9ObOgQ+8n2dU74MVugtrdxBJTc9NIoQ9EvN
	 2jf6olG3rDxC3cVwePkRJu/i+mZqOR1qSlDurj+lGruPSd45csvWTxJdG6LaeTmrKE
	 BCin1jDySBQ2riyICHY/IsedvkykM0cY0any09fnLsVO/loBRA1D+nmKVElmvZAgk6
	 HpImWvEQbj0cgeRHuCu7o1wyPu7EA+U2T8UE0qILM1bNKD0BBWAvKvG84W7h7nrUDm
	 ef5sTE7ABU1DSA7PlDYZdJkDRmgu0yDdsdW9Z1y5fGN70tI0ZXCi1Kj/9tggM/cGtO
	 VKl+EfrMMMI0g==
Message-ID: <sashiko-outbox-269111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] Add Raspberry Pi RP1 ADC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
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
Date: Mon, 14 Dec 2026 17:07:01 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("dt-bindings: hwmon: Add Raspberry Pi RP1 ADC"): 1 potential
  issue (1 Low)
- Patch 2 ("hwmon: Add Raspberry Pi RP1 ADC driver"): 1 potential issue
  (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214165301.2499=
8-1-cheng-yang.chou@linux.dev

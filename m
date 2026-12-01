Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088065;
	b=1vkrCrAOtC91KZb57AKYlF7yHH3u2m1xh8bZkQZKnOJcerye6dq/43uRnlQkW63MAYCO
	 /OKA3qwjgyfxObLU3JrvP3zTLAhwQMqoiGnG3WrJa9uH1Fl4Y78afXt7//1w0hN8CQCQw
	 LEXkhr2GYKq4xv4GZY02P53p4ehO6zRKQ4Wl/ShIZZKNsbNUyfbcs+N23/MOiSgVruJxf
	 OaY0LE5CX7aCgn5lT+gfA9T3Q73fRqpvROmJLCGtcwnAVEMVDDxkVBrIJQwZQ7D9Ryfzt
	 GLNGcDqLgY1xlfW/knLaS9hlA85phMtOBlYzBn6yRe2bKArwCcUC86B/2+fcjNs89ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CyD+UPXLU1ZYRofLVNP/0ns/gdK/yAT8c7Jwcqf7Ey8=;
	b=N1BsWK/hSCu7Hcibif0jRoj+LTopQMAGmJrK6zcYHSQZ6xVeFSabcGnm7CKLYjNP+Lya
	 X9q4WXNei/oYphVwCtw/SGFWqFgp2zdmw2Q++rg0TiBqcm4ghotP1vtlYoc35yK4eHMkU
	 fGdIsPSpcpx4gBXhvQBtXPp76Lq3+XQWGfVJeEdhNWzZPreW8eWZR7Atwl1V7usjAqLrI
	 g1ZlZpQpTGp7wVd8ZYIAUSJORyX3lkvibHstBeJcDTUwJkJTjd+yoBnfcmMaU13Fpaq3W
	 RWYJYWS3+n1fD4WnNybTcCO6hMnvGzWbGpuPudWd/3uimyfj2M0UgXQaTDV3zlbfuLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQ1+lPcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEDC606A320
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 01:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQ1+lPcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB711F000C1;
	Tue,  1 Dec 2026 01:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088064;
	bh=CyD+UPXLU1ZYRofLVNP/0ns/gdK/yAT8c7Jwcqf7Ey8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XQ1+lPcO/XQfajUqVJR/oA5YN4qvghNc7unE3FCqmCqN5uVTNqIcQgBClMq4M2Brb
	 39CTHJuLMTX73Uvf7fvUK9DpqdKQ9v4MqhODMjaHgBxTaN/98XlNOxqhVpdgqxSBXw
	 ABnttxufDTG8WUfwAu3wJRzgcXJLxz8mIRvB1xz0iPRvlPffwPi0Au4KdN4yTbj/m0
	 d0Fd7ZdiXOmf1GdSnAJGPK2qusFlx29iDblpyZAdnEBPyhi1aVMtosbroUdTtSZWRP
	 wjbOKNkB6So25b6iLnfZd3J4uYPAdbRrv/RhBic1wFhqCxK/6tlyRpehSmFz0+OKK8
	 BiHOOuHWlFUqQ==
Message-ID: <sashiko-outbox-242318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] hwmon: pmbus: Add support for Richtek RTQ2886B
Reply-To: sashiko-reviews@lists.linux.dev
To: cy_huang@richtek.com
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1796086905.git.cy_huang@richtek.com>
References: <cover.1796086905.git.cy_huang@richtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:21:03 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796086905.gi=
t.cy_huang@richtek.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147758;
	b=q7L+ZK2zVhS7JGxqkg/jiYHBqYbgW4l4RvytJxciB2Le5ZRRjtm5pGMWhcQ/OJPiOmtI
	 WK/CuaTRipcK4vT5JkpSPZqyE7HMjlunjGbxvwiyXZCcuc5KviobZHCzwEVUnUeRJ1QcY
	 L8W8W77o8mdpa+Gdzyh49YvQ96j1To0YRaguyp7exxOk/69fvgJFFPDud6eRVilFJBVaW
	 UGm5JJ9wLMQzKooEfbSf7k6E/78dcGBxv8f/lXmDlcbMTQlrRqNAutL7rf4oD+BXDRCTw
	 Vvuc9MPgK2WAaEkxyHyKqXS6gjd4TixixhFOPlX/zMM1jL+FQNT9BxdL3OYgZCTFSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Xg6WkScnPdg+IaMm34Af8t11opLllyUyC4Gy1HlSFok=;
	b=iz8c47WrXBh/toM18uMHc8nctcwtq9oW5i9YxfiDpZFK3DFka9RsV5ydyXgv71V4wi16
	 3RgPMIZcRRdh8leHuOlob9lULAF0GK+61ezA0RxR+e7aKrdeiujdcq8o3px1jO1ibnzxr
	 lJqE5DumJfdnKrb5Q38FQxo+/aY8+U2fHNP6lTxxQBxoYhJFqFefkpxJ9ZxesJV7+M8BT
	 RGrBEGBU6PRVSMhKceXATF1fjTw/Pq1JqluA6Xiwd7C15/CTivj/VFFnbgRCcwlA4DjJ4
	 T4MMBP1Ob8LNd/JXhqbeTCFrhrkzSqYEwpY8t97eMkgbPx0lRLZMFBgBL44P2u3hiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxJRS0ph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD918606A337
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 17:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxJRS0ph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4281F000C1;
	Tue,  1 Dec 2026 17:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147758;
	bh=Xg6WkScnPdg+IaMm34Af8t11opLllyUyC4Gy1HlSFok=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LxJRS0phrLOCnJUFty7pAAD9FV38TTKb/SjDkUWKRjs+i/OXW7hyodLcwH4Q2gBMT
	 ljlWEFISYBW1W39Lb03jqNJZ1uTo8StkNCw6gYFnrULoID1UlA2XkQFAXigsWWVd0g
	 jNTuplST6TShnkrnD99LepwIyEcdW1Vk5gmu6k4vIA8cT+dTKPNurpenYn1Y0zPsom
	 8j5q1zy3SsUzPShxkFV4DsLpOLKXPetaZNQHiZS6WiiQpYAxCZDzakpUXeiGZbPkiB
	 cKiKMiFTKKk9+vUVdKGiHYPsjGbIPhceA1xiWoTqx3kc0/B98r1kjjeVop3tTW/s/Y
	 1aue7mf2uGjVg==
Message-ID: <sashiko-outbox-243919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] hwmon: ina2xx: add support for TI INA236
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Fainelli" <florian.fainelli@broadcom.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:55:57 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201174532.3114=
634-1-florian.fainelli@broadcom.com

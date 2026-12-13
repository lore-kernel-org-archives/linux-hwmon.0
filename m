Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183484;
	b=CJlssgEyDqkHgkZXLj9b7xbM9YPxHFYGX9wHnXMJspqWaJbKBJBPfJwzmYdcggc3tFr9
	 gXRwe1daGuuUeUAJVfMOJPVrRVszO5RD2rr+9TqC3uG4SQNwB5FnKTjBO2fF/RZ5KsHVo
	 k8hKp2BilnC8N+w1D/lhrTiGlKeYYQShB7u3RgJ6Jm91xwGyDh1lmbtXs56ayFIi0H1cI
	 TYtqi7ewWzpxCXvrhgJUURAWqFtAzhy7J5qvMDO+1ovbXAtYlyntN+HnyzabGcozQNdDS
	 mJxSqD0GDADDORh6LzWo4QFYam0u8scXz8BSgRgTdhgUZNBnBLg34fLE7jX/6yZolog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mKXXvAk+ICEKoDsUU9QmECP1++Sgp9uoaZeieYcDD7Q=;
	b=0V/01rnU3T11wxHqiphLiwmrQAezNrc4xOyD5M1b9RH+qeD+5jK7flVEGFs0pn+JK7F4
	 cQ5TIouEr8x+yzy/EsaU6R905HYUmsRjFUzWBi8wzD/zOhO9dbV5qVoJ7sZuBGSLkSc7c
	 Rz4pCkw0b1AQUnYySeiqGvp/nHH/HcVcU/g1kG+pKHtH8gBjEvaKccjoKkPRKhPKpxAmV
	 Ue8+ZCRyZ0HhcCIWZgosVXRu7cLjeUGLAYIGlzPrNp0KWpaTOfuBV/pSfWZLkP7EJYPb7
	 dDeQ5ky0f2QDKZeOIgjfejFwntEzLDv+LSwVKdsRklvgDkd9beq9zeeG3PRfITyyByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEg2yi06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5F2606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 17:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEg2yi06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077741F00936;
	Sun, 13 Dec 2026 17:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183484;
	bh=mKXXvAk+ICEKoDsUU9QmECP1++Sgp9uoaZeieYcDD7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FEg2yi06bUtubE+YfwQolpChfd2KKIswX2mJsIFR9VAr2GiD7sufeo7hEK6b6hz8w
	 T7xgce1mL4mmSjacI7GxMT01DwrAwcowB2pJfSPHlxscXg+LBkXuZYm5xKlKQy7Nbz
	 dgdAr01DeuapMp9EsmOmTtzDvm9GTUL6dWH01HYkyndk29wKyls3vNYdub0DFltWhR
	 I2RG/drY+PJyiBrKyXBmBTCEEpPs86yc73TqJmsSwyJ1tqFb/WMajbZTCbhn62qv32
	 py7Z15QnanMvaQfjy4Po4HhPh0dYIrLNPpLd/QsjIDYTnqQRZtuKm9wMpOhvUMKKle
	 S+mtnjUq0t/gg==
Message-ID: <sashiko-outbox-267103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] platform/x86: Support platform profiles on TIMI
 A29R (TM2127)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miqi Zhang" <tsubakui39@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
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
Date: Sun, 13 Dec 2026 17:38:03 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-huaqin-hqw=
i-tm2127-v2-0-54b6dd89a830@gmail.com

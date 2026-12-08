Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742133;
	b=W9CHxXBRvK4a6F53z+wRaKjSm95udQ9p04K3Z6RhELMqENfatirTaq7erm9mnOJHW7ym
	 JrxjS2AGPRCZm5OWXwVn4XRkRyLVHwze/ox7qc+tR0sgwa2waeua3+pn67frDhsBS185K
	 FtTURn/eCK0XZvZtaPwJSI60bK09HdbgnGi6PFSX/TkTixzB+6MalRrw8Cl/mrwrvvy0W
	 peqSNYMFSZWgCxIffUT3Mxyj4PSTLeE45AWXibcytT9hftiY6YtOWFsYtfS9FHdmyz7u0
	 knsxyhuPQHVN/YhnOuWUUCG/RsoIkRKzjMYb3EIcpIID48UwVolAaCSgloRufOsTZ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+NoNhYHUpRXfaxuvdb2uvSYMZkvebtpvvjInW91sn6c=;
	b=yIso+9tc4bSwMfZmtcKiEwn3mXl3q0IW9+f1QRzTEzxII/IVuY++tZ5G8anQwH8RN3bL
	 SlQEyAesN0e/Pt2NiMhzwAJZm9hra3yNM8D+LW+TnylCpGDtgLuUVNqLyogj+2CQV8VPh
	 DIBpMPNlBbWpV/pJWZY4uP3ofy4g34y5bfLZO0BVGYLndmVxnGClzVMq2M5mWg9iL4RBN
	 H/MSQg1Q4AEHHA63ttGDJNqpRMT9MaSFp9EfFL+Aj7gkYNcSsukAxM5UwZ0aOqLPnXwkn
	 Jf6ksC5bdeTa4mrisOpgt8URs9bqF8IupytyhvuDnkMbTczLRIG2Jp38N0EZGODnNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRT38xZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3596606A688
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 15:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRT38xZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D21F1F00A04;
	Tue,  8 Dec 2026 15:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742133;
	bh=+NoNhYHUpRXfaxuvdb2uvSYMZkvebtpvvjInW91sn6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FRT38xZuiyMdBdnQC5RJ2xBRQejqtH2F8SQmI41Oxn8MRTXsn62gXzlDC0nbAY7xo
	 upSSEsxhMnjuIZGiAgGG0wnTxNfmJ4y+w1/eUVgRF0RTRsqmqrMgjZ5hS57S/z/UzR
	 iJ97l1UCE2pszASZFgWGb1uPnKtZ1meCijBR1vDWdMYerIpXmV9EDOe8aU1oW8JVfm
	 AXtg9Kl9yf5t/QooeSI4+OdF0X6DMSgParo6cvJohRLSrCuFvtKuqvEb+2+yCsDz3X
	 kI/nSX7rbE+8RSFpOoJquavl1TTd/JptMe1QhwSNJCqQtuOgGxbtkjAJ6OtLSkROE/
	 ocsw6Xt5yi7cg==
Message-ID: <sashiko-outbox-256829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (pmbus/mp9945) Add support for MP9946
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dawid Glazik" <dawid.glazik@linux.intel.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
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
Date: Tue, 08 Dec 2026 15:02:12 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208154214.4116=
969-1-dawid.glazik@linux.intel.com

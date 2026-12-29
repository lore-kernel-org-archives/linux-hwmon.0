Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557455;
	b=fkxJEBQsDF9n9ijQmXY1oY2BUq49VGGGdMIECj2xLd+0oOaiVwUklJB/sHBcIWU8m/hG
	 fRtYCkDuBW+vFWGcVgUL0Ec6yulDdXboVYXXknBlqpTcwvHRB2lIXtGADiyW7Et/1Hh3n
	 QgzWuy92ChlJL+9roLtodE668g6EY0cSy2mskN+TsudbOVh1atsjjGifrGUNPuU3bnvLV
	 LFjS3MgjLr3xwU22XzZULYRgua0fIcVvAFVHrFF3b2Ezp+NxnDIGqtJ2/K3FdEM4aS/Y0
	 3WQeYMf//kQZxznk0hrq8IJaJjYfckVSXaSsiGGYZ2GnJdXKoJWxkDTTBkr+lbx6GXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ManAsv5uTnNYA5rltK8FO7IqeWC0LFRTxHLV7/Kd8w=;
	b=L973SGR0MKKcEGro4X88WhKOsSPDgYFCC2bSSLcQ1zaA2PdOQuDGMpiMpgUqCHaBXLd7
	 c07kcC6VrCa3C9wQ7e3+e/LyJCbzQijQaTcJ/J/QLX3bTLqOLMO6xkmD7ZgOKVHmLmfec
	 ce7/69YISV+Eec0jKlqT4pHwih/JMCO8Pj5hMPXMz8Pl8dNXs/0HVZ8RdgcN+qNAYIUll
	 swPe6hMBPuSe47/ZddLSUjYAKAxAPlH5XQJg+px1CdNlSOXDkIuRBpCgmTOqs5CIyvwkO
	 3nf8rD99VU3oCpV0RF/D1q+tqShkijIoAiSbQPCzVYVoKDyYaV7CIYb8kVr7dk4PPnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv6KDAUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBAF606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 15:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv6KDAUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078891F000D9;
	Tue, 29 Dec 2026 15:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557455;
	bh=2ManAsv5uTnNYA5rltK8FO7IqeWC0LFRTxHLV7/Kd8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yv6KDAUiBmDbnzCni8N1JAppSLDhPPVHpNlI/SJBnM6sqxI1q+eNsPec8iGnFuCiZ
	 QCy4SxTVwaXjzCWfznKF6xaJ+HDf41+OKme6y3HCprOrqj/op/uIZS2wg2tLNP0NQ0
	 83i42ETs9AqTYxK139Wb2OYkOQLODWlGjiVAzHyQ2vMy/lO2dDeJY85wFcR0G0xGr7
	 RmU15r+MQBFHYxxWda9aOuXGSNZYZyytS2xwBZpvglwbcZfxKf8qgkpEG+Jf41LQyI
	 EJvrRPhNiBphxMLCBoUEknanX1eb43R5/gqEG7HNzUEv6wftyTyoDw3Hw+Wx5fu8rn
	 dzxPYMv9GDvww==
Message-ID: <sashiko-outbox-291705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 0/2] Support autoloading for hp-wmi-sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229150337.21311-1-W_Armin@gmx.de>
References: <20261229150337.21311-1-W_Armin@gmx.de>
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
Date: Tue, 29 Dec 2026 15:17:34 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("platform/x86: hp-wmi: Rework event handling"): 2 potential
  issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229150337.2131=
1-1-W_Armin@gmx.de

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996282;
	b=FixUmSh7BCfWcCiMM5mcKJ/M8DbNaBqqlmR7KXN7NAyVBFkMIKjs94Qu2KhWskir65PZ
	 sN9i7hT2lFhUgZbaC0SNzMszySel13LVVojmBdfZ7AdSd3YJCVTq3K3p1uKMhRFFYuDqX
	 /3hpjLvuDmVnVf4JqtwARHCxIlNXzgKEEBEKnqcwOPokR2IVFdyh8HM+E781TapwraaEV
	 A2/inc6dINMzBc//q85i9Lzdc/Q4DgbJm2a0VkC5+ux/FRszDRPQUdTaVWp57eOFHiP60
	 YqAiXBEPQfvtPLgDmcDcFg6dvXO1yBiM3aE3NEAZXf/tfNH/2YgVznLtxYSU5lxiSFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=H4kM6yAUPunGHXE8UNyb0dRV/kKadNQdG3OFl1AWhdM=;
	b=d2AGCo3p23JbzXqPqOqr6cKrxjwjTuattbSxd9QQko6+rdt1fICFIObEjyuD1kCrDPgZ
	 PCC3wA35ukftmBqGour+iwQCNzJkdSq03Pvtjqb/kBmoXpkeZAMCLexeFk5TbL/2l83Pl
	 oKDaC8Ik7TQdW9oULY1MmqAbGYS8K6IWezMjRXmZ5A0YeFrJv/5/nMViAA2kPZ8FbbewA
	 44vvg3Z4eRwvy5VAPpw/sHvykkogNOM+vq1nQWzSLSkPuYDBMScynQz42E2Ckxf/UMIfn
	 mNq92rRJl53fq5C23RXpPZzHH4iAsPtLvC5Q+Ra+semiPILNWpl+SEMKYbyQ0LfzRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfQtupj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B925E606A31C
	for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 23:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfQtupj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7311F00897;
	Sun, 29 Nov 2026 23:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795996282;
	bh=H4kM6yAUPunGHXE8UNyb0dRV/kKadNQdG3OFl1AWhdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mfQtupj6uMfk9dEPjLNz/1tcAUgXXZ5W1MyYAFSzOj6vUoj4r+rgtmTHk3yS1o2uY
	 f4fVYAQy1mE+3ikhEOKAj7yRO8tK57PPFRGt5sBBZhcSJk1Rhn0vjbN04iN7doLMw5
	 On5arfRXcy2EP1ZEiZittbzj2xSGO14dwjyMhhegyQza/CTbCrOhFMjBK4pODDavHB
	 MhLJaZEKA6xdL516tfl+ziqIRM59NX+Qz2m2ki0Sg+YFUHZeGB4WGBZsux7/WjAgnb
	 /BpW7q0JO6Gh9/pGerao4STJm226xZAJZLijCnU4tBVGu9nMJvDQn5haz9JoQ/fphF
	 VMKQ7gYOErTSA==
Message-ID: <sashiko-outbox-240101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/2] sy7636a: power the panel only during updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261129234207.138115-1-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 23:51:21 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129234207.1381=
15-1-pmazzini@gmail.com

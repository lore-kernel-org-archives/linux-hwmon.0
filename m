Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892831;
	b=m7sKHlWrgZFb8WmuQqxmXdiurYnllm/nMuXcriI22yx2JqF76u0n5RamDKmGt0LWWrM0
	 JjEOxMRBYkSDSKgC4SZciNmz9ROSkn29h4OCcbE6xfpVY28Fzjzu2G2btn8eW6n4EowUi
	 ISf74vxtAWHFlzMhnfqg5CZKMqnnTu8f5F09hJufHuvw4slYEPiipqmaQNa9mCf1uCv+u
	 rCsHt80nyZAhUW2wkdp4HCPBxUuWfr0GNN/fv+Ok6en6tV5Exn+TzKFCxHLcRAJ30NScv
	 JNv7pUne1jAyCdau7nHjjOwR/TOjEAiVk//micn5M47PAq+pXCi29xKcF5gLM4SL4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R48xXE9qHto56w9KqYMj6HNjQN36rqK9wvHMJJYYkvI=;
	b=0laG0suW07yXd6XM2SQEtwuM3L+nCnBfAZvT4tUuvRjqpiLoNLT9NoYFfNarWNFoArQN
	 D/Ky7Lq4FFmU6nur8F5LhZfRPpPippDW+I06Lqdo4+5NWMT3apH0jyKhRYayG8TSNzKr5
	 HAtG/MbOvWmk/lFoibdjQYjCyYobDExfChjuc/2qWoQJi/+Cd/+DnMO9233jIO5YqWdYa
	 UDzb9wqAY+tgGImvdTAcKKrp23AkLnSIhuHgwGrMAd8BCu7WouPXnt324ZdFIF99KNCh3
	 iobenlo3v9lJcI2+79UJ5RLCPxGzIFfqhNfwik2rfkqwtM73oEG2fAqD4YQ0MsdYCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC0fq83h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE15B606A330
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC0fq83h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98AB71F000D9;
	Mon, 21 Dec 2026 22:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892831;
	bh=R48xXE9qHto56w9KqYMj6HNjQN36rqK9wvHMJJYYkvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PC0fq83hcHGzXrcCVv3L40AndFphwIO6/9Me6Hp1KkMp3BJcYhcr3YFGG3S5Jpwp7
	 ak3qlm5SvNtnNFh+VnPlOuXbIY0Gc4i0YKObwKdP6MG6CpL8kgB+BfOCI2mWp45Aac
	 tpiWfwCXc+vWzNsjFkr+ehZ9axxAsu86eRrdeRv8/CTWgv59TWEq3MfTBG0Iw/RIkq
	 C7Ce5VDYwYlPRCSDmK2DLdrjkLB9XMGf2JXy0BQtzjVXuzvdyrpn3jxhZYx6fBDFkc
	 a4KxNUIyTkCKI69cUa1ZPglYyfhgoSpn0e1US+o+hV2o+7nGkaBgcbdii8B6QHONlQ
	 TmVF8/oiLUqPA==
Message-ID: <sashiko-outbox-283428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] hwmon: (it87) Add IT8696E support, MMIO, and fan
 control fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221221542.12374-1-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 22:40:31 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2, 3, and 5-8: no issues found.
- Patch 1 ("hwmon: (it87) Restore start pwm value when leaving m..."): 1
  potential issue (1 Low)
- Patch 4 ("hwmon: (it87) Fix in5 and in6 limits on IT8696E"): 1
  potential issue (1 Low)
- Patch 9 ("hwmon: (it87) Restore limits and settings after resume"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 4, and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221221542.1237=
4-1-brian@bmak.me

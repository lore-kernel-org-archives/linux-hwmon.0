Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215904;
	b=jFAVKIM/HuPawqN61QHZR9L1IcAy26YN/VCeoFNwqk75cKgy/rzl/p1AZrEImCNi/w2O
	 iM/O4YSXNYrJ7hJ7W9K0Mf5OLQ8n5nSfTfVqBuX7HAkF4mjaXxRz+JSOQXo1PY/EfkwjN
	 mnnItxOYPMTYN4jnf2+vm7JdBcMIZ9uY/dqfiaCZUlMFmbCMKR9YipE44Vkru8okq77jV
	 tNQ+SErs2eeAJgn1bgxOY69AEjl8ZuA1s5CEsjdJ/ItAIi/rnw5tggrFa8xXs8Ai86AH0
	 iMsc88EQHufKwxi3PDJsKtZXnA1CQ4vHAtvJH2DWB1PfQqwFJ60FljW/IfzaJlXjiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mkSgXSMVCN+67LoHQNjqOehICHmBNTbqpvBaxQhhUac=;
	b=rnUkAiugfBiHRTgO53v44tQlmVp3cY5fKVHMCNqwIuiPg7YOEXZmFJRwfmA95rVOBVRo
	 fmug/pWMXd3hFoaS8Y9+5qrPDbWXf8tNILANYEo8NHyzYVDOCQFqvnxw4FiP30CzhBOOD
	 2uhKoRTrxsjMWH3ooVUeIpUOz0ki/udz5+Q8zdbJtCOQIrAYDTqfhzxDpe9fneLE/QDeC
	 BsTLk5Am4TNlU+CS6N9agHP1rS86SLJOVzQAEC2x4L1eGxPldB12L+5SDG5iUu58Ld6fn
	 UiI6lh9WzkcIDiFfhEHc/MPZAM6F/FVSu2q0u6z1YsERVJKDRzQAwcgzLwWRdxF4CqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYxGuP3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F6C606A32D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 02:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYxGuP3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4001F01563;
	Mon, 14 Dec 2026 02:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215904;
	bh=mkSgXSMVCN+67LoHQNjqOehICHmBNTbqpvBaxQhhUac=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MYxGuP3B78ki+oxNfBtB4zCEDlMm4L4ILg0v6Ojcev8zQWTviM0DPSZklWNjg/kWr
	 W7Qy2pWfV9/ECQKo5p7uVjTQJ/9xySkKHVTeODyjliF9mppkZisb3mRvtNsZwZ72RN
	 IcGtHI9MV+lypxgQ8CtUXhiVR9bq8dK0pqNhJtYeJ71foWD5bghu/nUJjL6tOAEKyZ
	 btUUt7RBZYUUY+Cu9sOkdT/gRR7W01eU8r2r3ZlFm1cWXwQteYTQqou3m+vcToqTZ6
	 n8d8gUNSZxGRTnDWOf07kb+3+vZV0mveVgwzyMfPozwDfd2rOy28WoL5q5zxShwkBj
	 yjTfWxTYfhScw==
Message-ID: <sashiko-outbox-267681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p
 Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797215076.git.ldominguezvega@gmail.com>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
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
Date: Mon, 14 Dec 2026 02:38:23 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("platform/x86: bitland-ec: Add driver for Lenovo Thin..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797215076.gi=
t.ldominguezvega@gmail.com

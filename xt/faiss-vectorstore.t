use strict;
use warnings;
use Test::More;
use PDL::LiteF;
use PDL::ML::RAG::VectorStore;
use PDL::ML::Vector::FAISS;

subtest 'FAISS VectorStore' => sub {
    my $vs = PDL::ML::RAG::VectorStore->new(backend => 'faiss', vector_size => 4);
    is_deeply($vs->search([1, 0, 0, 0]), [], 'empty FAISS store returns []');
    ok($vs->upsert([ { id => 10, vector => float([1, 0, 0, 0]), payload => { text => 'x' } } ]), 'single-point FAISS upsert');
    ok($vs->upsert([ { id => 20, vector => float([0, 0, 1, 0]), payload => { text => 'z' } } ]), 'second single-point FAISS upsert');
    my $hits = $vs->search(float([0, 0, 5, 0]), limit => 1);
    is($hits->[0]{id}, 20, 'FAISS top hit is id 20');
};

done_testing();
